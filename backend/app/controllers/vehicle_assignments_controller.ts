import type { HttpContext } from '@adonisjs/core/http'
import db from '@adonisjs/lucid/services/db'
import VehicleAreaAssignment from '#models/vehicle_area_assignment'
import VehicleDriverAssignment from '#models/vehicle_driver_assignment'
import {
  createAreaAssignmentValidator,
  createDriverAssignmentValidator,
} from '#validators/assignment'

export default class VehicleAssignmentsController {
  /**
   * Assign a vehicle to an area, closing out any currently active
   * area assignment for that vehicle.
   */
  async assignArea({ request, response }: HttpContext) {
    const { vehicleId, area, effectiveFrom } = await request.validateUsing(
      createAreaAssignmentValidator
    )

    const assignment = await db.transaction(async (trx) => {
      await VehicleAreaAssignment.query({ client: trx })
        .where('vehicleId', vehicleId)
        .whereNull('effectiveTo')
        .update({ effectiveTo: effectiveFrom })

      return VehicleAreaAssignment.create({ vehicleId, area, effectiveFrom }, { client: trx })
    })

    return response.created(assignment)
  }

  /**
   * Assign a driver to a vehicle, closing out any currently active
   * driver assignment for that vehicle.
   */
  async assignDriver({ request, response }: HttpContext) {
    const { vehicleId, driverId, effectiveFrom } = await request.validateUsing(
      createDriverAssignmentValidator
    )

    const assignment = await db.transaction(async (trx) => {
      await VehicleDriverAssignment.query({ client: trx })
        .where('vehicleId', vehicleId)
        .whereNull('effectiveTo')
        .update({ effectiveTo: effectiveFrom })

      return VehicleDriverAssignment.create({ vehicleId, driverId, effectiveFrom }, { client: trx })
    })

    return response.created(assignment)
  }
}
