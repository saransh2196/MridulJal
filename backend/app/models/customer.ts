import { DateTime } from 'luxon'
import { BaseModel, column } from '@adonisjs/lucid/orm'

export const CUSTOMER_PAYMENT_MODES = ['prepaid', 'credit'] as const
export type CustomerPaymentMode = (typeof CUSTOMER_PAYMENT_MODES)[number]

export default class Customer extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare name: string

  @column()
  declare mobile: string

  @column()
  declare address: string

  @column()
  declare area: string | null

  @column()
  declare paymentMode: CustomerPaymentMode

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null
}
