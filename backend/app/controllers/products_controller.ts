import type { HttpContext } from '@adonisjs/core/http'
import db from '@adonisjs/lucid/services/db'
import { DateTime } from 'luxon'
import Product from '#models/product'
import StockTransaction from '#models/stock_transaction'
import { createProductValidator, updateProductValidator, stockTransactionValidator } from '#validators/product'

export default class ProductsController {
  async index({}: HttpContext) {
    return Product.query().orderBy('id', 'asc')
  }

  async store({ request, response }: HttpContext) {
    const data = await request.validateUsing(createProductValidator)
    const product = await Product.create({ ...data, unitsAvailable: 0 })
    return response.created(product)
  }

  async show({ params }: HttpContext) {
    return Product.findOrFail(params.id)
  }

  async update({ params, request }: HttpContext) {
    const data = await request.validateUsing(updateProductValidator)
    const product = await Product.findOrFail(params.id)
    product.merge(data)
    await product.save()
    return product
  }

  /**
   * Record a manufacturing stock movement (produced / returned_in / damaged)
   * and adjust the product's units_available accordingly.
   */
  async adjustStock({ params, request, auth, response }: HttpContext) {
    const data = await request.validateUsing(stockTransactionValidator)

    try {
      const product = await db.transaction(async (trx) => {
        const product = await Product.findOrFail(params.id, { client: trx })

        const delta = data.movementType === 'produced' ? data.quantity : -data.quantity
        const nextUnits = product.unitsAvailable + delta
        if (nextUnits < 0) {
          throw new Error('Insufficient stock for this adjustment')
        }

        await StockTransaction.create(
          {
            productId: product.id,
            movementType: data.movementType,
            quantity: data.quantity,
            notes: data.notes ?? null,
            occurredAt: data.occurredAt ?? DateTime.now(),
            recordedBy: auth.user!.id,
          },
          { client: trx }
        )

        product.unitsAvailable = nextUnits
        await product.save()
        return product
      })

      return response.ok(product)
    } catch (error) {
      return response.badRequest({ error: (error as Error).message })
    }
  }
}
