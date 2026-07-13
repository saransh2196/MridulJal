import vine from '@vinejs/vine'

export const createPaymentTransactionValidator = vine.create({
  customerId: vine.number().positive(),
  amount: vine.number().positive(),
  type: vine.enum(['deposit', 'payment'] as const),
  method: vine.string().trim().optional(),
  occurredAt: vine.date().optional(),
})
