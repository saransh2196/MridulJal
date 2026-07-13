import vine from '@vinejs/vine'

export const createAreaAssignmentValidator = vine.create({
  vehicleId: vine.number().positive(),
  area: vine.string().trim().maxLength(255),
  effectiveFrom: vine.date(),
})

export const createDriverAssignmentValidator = vine.create({
  vehicleId: vine.number().positive(),
  driverId: vine.number().positive(),
  effectiveFrom: vine.date(),
})
