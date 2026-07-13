import type { HttpContext } from '@adonisjs/core/http'
import Customer from '#models/customer'
import JarTransaction from '#models/jar_transaction'
import PaymentTransaction from '#models/payment_transaction'
import { createCustomerValidator, updateCustomerValidator } from '#validators/customer'

export default class CustomersController {
  async index({}: HttpContext) {
    return Customer.query().orderBy('id', 'asc')
  }

  async store({ request, response }: HttpContext) {
    const data = await request.validateUsing(createCustomerValidator)
    const customer = await Customer.create(data)
    return response.created(customer)
  }

  async show({ params }: HttpContext) {
    return Customer.findOrFail(params.id)
  }

  async update({ params, request }: HttpContext) {
    const data = await request.validateUsing(updateCustomerValidator)
    const customer = await Customer.findOrFail(params.id)
    customer.merge(data)
    await customer.save()
    return customer
  }

  /**
   * Current jar holdings and money balance for a customer, derived
   * entirely from the jar_transactions and payment_transactions ledgers.
   */
  async balance({ params }: HttpContext) {
    const customer = await Customer.findOrFail(params.id)

    const jarTotals = await JarTransaction.query()
      .where('customerId', customer.id)
      .select('movementType')
      .sum('quantity as totalQuantity')
      .groupBy('movementType')

    // Charge total needs quantity * unit_price_at_time, computed row-by-row below
    const chargeRows = await JarTransaction.query()
      .where('customerId', customer.id)
      .where('movementType', 'delivered_filled')

    const filledDelivered = jarTotals.find((r) => r.movementType === 'delivered_filled')
    const emptyCollected = jarTotals.find((r) => r.movementType === 'collected_empty')

    const filledDeliveredQty = Number(filledDelivered?.$extras.totalQuantity ?? 0)
    const emptyCollectedQty = Number(emptyCollected?.$extras.totalQuantity ?? 0)

    const totalCharged = chargeRows.reduce(
      (sum, row) => sum + row.quantity * Number(row.unitPriceAtTime),
      0
    )

    const paymentRows = await PaymentTransaction.query().where('customerId', customer.id)
    const totalPaid = paymentRows.reduce((sum, row) => sum + Number(row.amount), 0)

    return {
      customerId: customer.id,
      name: customer.name,
      paymentMode: customer.paymentMode,
      jars: {
        filledDelivered: filledDeliveredQty,
        emptyCollected: emptyCollectedQty,
        emptyOwedByCustomer: filledDeliveredQty - emptyCollectedQty,
      },
      money: {
        totalCharged: Number(totalCharged.toFixed(2)),
        totalPaid: Number(totalPaid.toFixed(2)),
        balanceDue: Number((totalCharged - totalPaid).toFixed(2)),
      },
    }
  }

  /**
   * Day-by-day ledger of jar movements and payments for a customer,
   * suitable for rendering as a balance sheet.
   */
  async ledger({ params, request }: HttpContext) {
    const customer = await Customer.findOrFail(params.id)
    const from = request.input('from')
    const to = request.input('to')

    const jarQuery = JarTransaction.query()
      .where('customerId', customer.id)
      .preload('product')
      .orderBy('occurredAt', 'asc')
    if (from) jarQuery.where('occurredAt', '>=', from)
    if (to) jarQuery.where('occurredAt', '<=', to)
    const jarTransactions = await jarQuery

    const paymentQuery = PaymentTransaction.query()
      .where('customerId', customer.id)
      .orderBy('occurredAt', 'asc')
    if (from) paymentQuery.where('occurredAt', '>=', from)
    if (to) paymentQuery.where('occurredAt', '<=', to)
    const paymentTransactions = await paymentQuery

    type DayEntry = {
      date: string
      jarsDelivered: number
      jarsCollected: number
      amountCharged: number
      amountPaid: number
    }
    const byDate = new Map<string, DayEntry>()

    const getDay = (date: string) => {
      if (!byDate.has(date)) {
        byDate.set(date, {
          date,
          jarsDelivered: 0,
          jarsCollected: 0,
          amountCharged: 0,
          amountPaid: 0,
        })
      }
      return byDate.get(date)!
    }

    for (const tx of jarTransactions) {
      const day = getDay(tx.occurredAt.toISODate()!)
      if (tx.movementType === 'delivered_filled') {
        day.jarsDelivered += tx.quantity
        day.amountCharged += tx.quantity * Number(tx.unitPriceAtTime)
      } else if (tx.movementType === 'collected_empty') {
        day.jarsCollected += tx.quantity
      }
    }

    for (const tx of paymentTransactions) {
      const day = getDay(tx.occurredAt.toISODate()!)
      day.amountPaid += Number(tx.amount)
    }

    const days = [...byDate.values()].sort((a, b) => a.date.localeCompare(b.date))

    let runningBalance = 0
    const withRunningBalance = days.map((day) => {
      runningBalance += day.amountCharged - day.amountPaid
      return { ...day, runningBalance: Number(runningBalance.toFixed(2)) }
    })

    return { customerId: customer.id, name: customer.name, days: withRunningBalance }
  }
}
