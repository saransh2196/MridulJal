import { DateTime } from 'luxon'
import { BaseModel, belongsTo, column } from '@adonisjs/lucid/orm'
import type { BelongsTo } from '@adonisjs/lucid/types/relations'
import Customer from '#models/customer'
import User from '#models/user'
import Vehicle from '#models/vehicle'
import Product from '#models/product'

export const JAR_MOVEMENT_TYPES = [
  'delivered_filled',
  'collected_empty',
  'manual_adjustment',
] as const
export type JarMovementType = (typeof JAR_MOVEMENT_TYPES)[number]

export default class JarTransaction extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare customerId: number

  @belongsTo(() => Customer)
  declare customer: BelongsTo<typeof Customer>

  @column()
  declare driverId: number

  @belongsTo(() => User, { foreignKey: 'driverId' })
  declare driver: BelongsTo<typeof User>

  @column()
  declare vehicleId: number

  @belongsTo(() => Vehicle)
  declare vehicle: BelongsTo<typeof Vehicle>

  @column()
  declare productId: number

  @belongsTo(() => Product)
  declare product: BelongsTo<typeof Product>

  @column()
  declare movementType: JarMovementType

  @column()
  declare quantity: number

  @column()
  declare unitPriceAtTime: number

  @column.dateTime()
  declare occurredAt: DateTime

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null
}
