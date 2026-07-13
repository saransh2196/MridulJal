import { DateTime } from 'luxon'
import { BaseModel, belongsTo, column } from '@adonisjs/lucid/orm'
import type { BelongsTo } from '@adonisjs/lucid/types/relations'
import Customer from '#models/customer'
import User from '#models/user'

export const PAYMENT_TYPES = ['deposit', 'payment'] as const
export type PaymentType = (typeof PAYMENT_TYPES)[number]

export default class PaymentTransaction extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare customerId: number

  @belongsTo(() => Customer)
  declare customer: BelongsTo<typeof Customer>

  @column()
  declare amount: number

  @column()
  declare type: PaymentType

  @column()
  declare method: string | null

  @column.dateTime()
  declare occurredAt: DateTime

  @column()
  declare recordedBy: number

  @belongsTo(() => User, { foreignKey: 'recordedBy' })
  declare recordedByUser: BelongsTo<typeof User>

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null
}
