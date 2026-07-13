import type { HttpContext } from '@adonisjs/core/http'
import { DateTime } from 'luxon'
import PaymentTransaction from '#models/payment_transaction'
import { createPaymentTransactionValidator } from '#validators/payment_transaction'

export default class PaymentTransactionsController {
  async index({ request }: HttpContext) {
    const query = PaymentTransaction.query().preload('customer').orderBy('occurredAt', 'desc')
    const customerId = request.input('customerId')
    if (customerId) query.where('customerId', customerId)
    return query.paginate(request.input('page', 1), request.input('perPage', 50))
  }

  async store({ request, auth, response }: HttpContext) {
    const data = await request.validateUsing(createPaymentTransactionValidator)
    const payment = await PaymentTransaction.create({
      customerId: data.customerId,
      amount: data.amount,
      type: data.type,
      method: data.method ?? null,
      occurredAt: data.occurredAt ?? DateTime.now(),
      recordedBy: auth.user!.id,
    })
    return response.created(payment)
  }
}
