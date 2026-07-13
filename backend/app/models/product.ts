import { DateTime } from 'luxon'
import { BaseModel, column } from '@adonisjs/lucid/orm'

export const PRODUCT_UNIT_TYPES = ['jar', 'bottle'] as const
export type ProductUnitType = (typeof PRODUCT_UNIT_TYPES)[number]

export default class Product extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare name: string

  @column()
  declare unitType: ProductUnitType

  @column()
  declare unitPrice: number

  @column()
  declare unitsAvailable: number

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null
}
