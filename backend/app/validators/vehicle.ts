import vine from '@vinejs/vine'

export const createVehicleValidator = vine.create({
  registrationNumber: vine.string().trim().maxLength(32),
  label: vine.string().trim().optional(),
})

export const updateVehicleValidator = vine.create({
  registrationNumber: vine.string().trim().maxLength(32).optional(),
  label: vine.string().trim().optional(),
})
