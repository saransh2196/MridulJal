import vine from '@vinejs/vine'

export const createJarTransactionValidator = vine.create({
  customerId: vine.number().positive(),
  vehicleId: vine.number().positive(),
  productId: vine.number().positive(),
  driverId: vine.number().positive().optional(),
  movementType: vine.enum(['delivered_filled', 'collected_empty', 'manual_adjustment'] as const),
  quantity: vine.number().positive(),
  occurredAt: vine.date().optional(),
})
