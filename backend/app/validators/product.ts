import vine from '@vinejs/vine'
import { PRODUCT_UNIT_TYPES } from '#models/product'

export const createProductValidator = vine.create({
  name: vine.string().trim().maxLength(255),
  unitType: vine.enum(PRODUCT_UNIT_TYPES),
  unitPrice: vine.number().positive(),
})

export const updateProductValidator = vine.create({
  name: vine.string().trim().maxLength(255).optional(),
  unitType: vine.enum(PRODUCT_UNIT_TYPES).optional(),
  unitPrice: vine.number().positive().optional(),
})

export const stockTransactionValidator = vine.create({
  movementType: vine.enum(['produced', 'returned_in', 'damaged'] as const),
  quantity: vine.number().positive(),
  notes: vine.string().trim().optional(),
  occurredAt: vine.date().optional(),
})
