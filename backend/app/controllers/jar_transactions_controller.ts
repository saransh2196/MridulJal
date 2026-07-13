import type { HttpContext } from '@adonisjs/core/http'
import db from '@adonisjs/lucid/services/db'
import { DateTime } from 'luxon'
import JarTransaction from '#models/jar_transaction'
import Product from '#models/product'
import StockTransaction from '#models/stock_transaction'
import { createJarTransactionValidator } from '#validators/jar_transaction'

export default class JarTransactionsController {
  async index({ request }: HttpContext) {
    const query = JarTransaction.query()
      .preload('customer')
      .preload('driver')
      .preload('vehicle')
      .preload('product')
      .orderBy('occurredAt', 'desc')

    const customerId = request.input('customerId')
    const vehicleId = request.input('vehicleId')
    if (customerId) query.where('customerId', customerId)
    if (vehicleId) query.where('vehicleId', vehicleId)

    return query.paginate(request.input('page', 1), request.input('perPage', 50))
  }

  /**
   * Log a jar movement (delivery, collection, or manual adjustment).
   * Delivered-filled movements also draw down manufacturing stock via
   * a linked stock_transactions entry, keeping both ledgers consistent.
   */
  async store({ request, auth, response }: HttpContext) {
    const data = await request.validateUsing(createJarTransactionValidator)

    const driverId = auth.user!.role === 'driver' ? auth.user!.id : data.driverId
    if (!driverId) {
      return response.badRequest({ error: 'driverId is required when recorded by an admin' })
    }

    try {
      const jarTransaction = await db.transaction(async (trx) => {
        const product = await Product.findOrFail(data.productId, { client: trx })
        const occurredAt = data.occurredAt ?? DateTime.now()

        if (data.movementType === 'delivered_filled') {
          if (product.unitsAvailable < data.quantity) {
            throw new Error('Insufficient manufacturing stock for this delivery')
          }
          product.unitsAvailable -= data.quantity
          await product.save()

          await StockTransaction.create(
            {
              productId: product.id,
              movementType: 'delivered_out',
              quantity: data.quantity,
              notes: null,
              occurredAt,
              recordedBy: auth.user!.id,
            },
            { client: trx }
          )
        }

        return JarTransaction.create(
          {
            customerId: data.customerId,
            driverId,
            vehicleId: data.vehicleId,
            productId: data.productId,
            movementType: data.movementType,
            quantity: data.quantity,
            unitPriceAtTime: product.unitPrice,
            occurredAt,
          },
          { client: trx }
        )
      })

      return response.created(jarTransaction)
    } catch (error) {
      return response.badRequest({ error: (error as Error).message })
    }
  }
}
