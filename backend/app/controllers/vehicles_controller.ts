import type { HttpContext } from '@adonisjs/core/http'
import Vehicle from '#models/vehicle'
import { createVehicleValidator, updateVehicleValidator } from '#validators/vehicle'

export default class VehiclesController {
  async index({}: HttpContext) {
    return Vehicle.query().orderBy('id', 'asc')
  }

  async store({ request, response }: HttpContext) {
    const data = await request.validateUsing(createVehicleValidator)
    const vehicle = await Vehicle.create(data)
    return response.created(vehicle)
  }

  async show({ params }: HttpContext) {
    return Vehicle.query()
      .where('id', params.id)
      .preload('areaAssignments', (q) => q.whereNull('effective_to').orderBy('effective_from', 'desc'))
      .preload('driverAssignments', (q) =>
        q.whereNull('effective_to').orderBy('effective_from', 'desc').preload('driver')
      )
      .firstOrFail()
  }

  async update({ params, request }: HttpContext) {
    const data = await request.validateUsing(updateVehicleValidator)
    const vehicle = await Vehicle.findOrFail(params.id)
    vehicle.merge(data)
    await vehicle.save()
    return vehicle
  }
}
