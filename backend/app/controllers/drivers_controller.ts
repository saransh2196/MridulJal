import type { HttpContext } from '@adonisjs/core/http'
import { DateTime } from 'luxon'
import User from '#models/user'
import Customer from '#models/customer'
import VehicleDriverAssignment from '#models/vehicle_driver_assignment'
import VehicleAreaAssignment from '#models/vehicle_area_assignment'
import { createDriverValidator } from '#validators/driver'

export default class DriversController {
  async index({}: HttpContext) {
    return User.query().where('role', 'driver').orderBy('id', 'asc')
  }

  /**
   * Admin registers a new driver account.
   */
  async store({ request, response }: HttpContext) {
    const { fullName, email, mobile, password } = await request.validateUsing(
      createDriverValidator
    )
    const driver = await User.create({ fullName, email, mobile, password, role: 'driver' })
    return response.created(driver)
  }

  /**
   * Today's route for the authenticated driver: the vehicle currently
   * assigned to them, the area that vehicle serves, and the customers
   * in that area.
   */
  async myRoute({ auth, response }: HttpContext) {
    const driverId = auth.user!.id
    const today = DateTime.now()

    const driverAssignment = await VehicleDriverAssignment.query()
      .where('driverId', driverId)
      .whereNull('effectiveTo')
      .preload('vehicle')
      .first()

    if (!driverAssignment) {
      return response.notFound({ error: 'No vehicle currently assigned to this driver' })
    }

    const areaAssignment = await VehicleAreaAssignment.query()
      .where('vehicleId', driverAssignment.vehicleId)
      .whereNull('effectiveTo')
      .first()

    if (!areaAssignment) {
      return response.notFound({ error: 'Assigned vehicle has no active area assignment' })
    }

    const customers = await Customer.query().where('area', areaAssignment.area).orderBy('name')

    return {
      date: today.toISODate(),
      vehicle: driverAssignment.vehicle,
      area: areaAssignment.area,
      customers,
    }
  }
}
