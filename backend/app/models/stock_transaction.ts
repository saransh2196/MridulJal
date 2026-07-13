import { DateTime } from 'luxon'
import { BaseModel, belongsTo, column } from '@adonisjs/lucid/orm'
import type { BelongsTo } from '@adonisjs/lucid/types/relations'
import Product from '#models/product'
import User from '#models/user'

export const STOCK_MOVEMENT_TYPES = ['produced', 'delivered_out', 'returned_in', 'damaged'] as const
export type StockMovementType = (typeof STOCK_MOVEMENT_TYPES)[number]

export default class StockTransaction extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare productId: number

  @belongsTo(() => Product)
  declare product: BelongsTo<typeof Product>

  @column()
  declare movementType: StockMovementType

  @column()
  declare quantity: number

  @column()
  declare notes: string | null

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
