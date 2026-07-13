import vine from '@vinejs/vine'

export const createDriverValidator = vine.create({
  fullName: vine.string().trim().maxLength(255),
  email: vine.string().trim().email().maxLength(254).unique({ table: 'users', column: 'email' }),
  mobile: vine.string().trim().maxLength(20),
  password: vine.string().minLength(8).maxLength(32),
})
