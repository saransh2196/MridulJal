import type { HttpContext } from '@adonisjs/core/http'
import type { NextFn } from '@adonisjs/core/types/http'

/**
 * Restricts a route to authenticated users with the 'admin' role.
 * Must run after auth middleware.
 */
export default class AdminOnlyMiddleware {
  async handle({ auth, response }: HttpContext, next: NextFn) {
    if (auth.user!.role !== 'admin') {
      return response.forbidden({ error: 'Admin access required' })
    }
    return next()
  }
}
