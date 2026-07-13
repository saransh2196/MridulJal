import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'products'

  async up() {
    this.schema.createTable(this.tableName, (table) => {
      table.increments('id')
      table.string('name').notNullable()
      table.enum('unit_type', ['jar', 'bottle']).notNullable()
      table.decimal('unit_price', 10, 2).notNullable()
      table.integer('units_available').notNullable().defaultTo(0)

      table.timestamp('created_at').notNullable()
      table.timestamp('updated_at').nullable()

      table.check('units_available >= 0')
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}