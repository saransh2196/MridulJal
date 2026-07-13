import vine from '@vinejs/vine'
import { CUSTOMER_PAYMENT_MODES } from '#models/customer'

export const createCustomerValidator = vine.create({
  name: vine.string().trim().maxLength(255),
  mobile: vine.string().trim().maxLength(20),
  address: vine.string().trim(),
  area: vine.string().trim().optional(),
  paymentMode: vine.enum(CUSTOMER_PAYMENT_MODES),
})

export const updateCustomerValidator = vine.create({
  name: vine.string().trim().maxLength(255).optional(),
  mobile: vine.string().trim().maxLength(20).optional(),
  address: vine.string().trim().optional(),
  area: vine.string().trim().optional(),
  paymentMode: vine.enum(CUSTOMER_PAYMENT_MODES).optional(),
})
