import { DateTime } from 'luxon'
import { BaseModel, column, hasMany } from '@adonisjs/lucid/orm'
import type { HasMany } from '@adonisjs/lucid/types/relations'
import VehicleAreaAssignment from '#models/vehicle_area_assignment'
import VehicleDriverAssignment from '#models/vehicle_driver_assignment'

export default class Vehicle extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare registrationNumber: string

  @column()
  declare label: string | null

  @hasMany(() => VehicleAreaAssignment)
  declare areaAssignments: HasMany<typeof VehicleAreaAssignment>

  @hasMany(() => VehicleDriverAssignment)
  declare driverAssignments: HasMany<typeof VehicleDriverAssignment>

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null
}
