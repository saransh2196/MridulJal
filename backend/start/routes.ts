/*
|--------------------------------------------------------------------------
| Routes file
|--------------------------------------------------------------------------
|
| The routes file is used for defining the HTTP routes.
|
*/

import { middleware } from '#start/kernel'
import router from '@adonisjs/core/services/router'
import { controllers } from '#generated/controllers'

router.get('/', () => {
  return { hello: 'world' }
})

router
  .group(() => {
    router
      .group(() => {
        router.post('signup', [controllers.NewAccount, 'store'])
        router.post('login', [controllers.AccessTokens, 'store'])
      })
      .prefix('auth')
      .as('auth')

    router
      .group(() => {
        router.get('profile', [controllers.Profile, 'show'])
        router.post('logout', [controllers.AccessTokens, 'destroy'])
      })
      .prefix('account')
      .as('profile')
      .use(middleware.auth())

    // Vehicles (admin manages fleet; area/driver assignments)
    router
      .group(() => {
        router.get('/', [controllers.Vehicles, 'index'])
        router.get('/:id', [controllers.Vehicles, 'show'])
        router.post('/', [controllers.Vehicles, 'store']).use(middleware.adminOnly())
        router.put('/:id', [controllers.Vehicles, 'update']).use(middleware.adminOnly())
        router
          .post('/assign-area', [controllers.VehicleAssignments, 'assignArea'])
          .use(middleware.adminOnly())
        router
          .post('/assign-driver', [controllers.VehicleAssignments, 'assignDriver'])
          .use(middleware.adminOnly())
      })
      .prefix('vehicles')
      .as('vehicles')
      .use(middleware.auth())

    // Drivers (admin registers drivers; driver views own route)
    router
      .group(() => {
        router.get('/', [controllers.Drivers, 'index']).use(middleware.adminOnly())
        router.post('/', [controllers.Drivers, 'store']).use(middleware.adminOnly())
        router.get('/me/route', [controllers.Drivers, 'myRoute'])
      })
      .prefix('drivers')
      .as('drivers')
      .use(middleware.auth())

    // Products (jar/bottle catalog + manufacturing stock)
    router
      .group(() => {
        router.get('/', [controllers.Products, 'index'])
        router.get('/:id', [controllers.Products, 'show'])
        router.post('/', [controllers.Products, 'store']).use(middleware.adminOnly())
        router.put('/:id', [controllers.Products, 'update']).use(middleware.adminOnly())
        router
          .post('/:id/adjust-stock', [controllers.Products, 'adjustStock'])
          .use(middleware.adminOnly())
      })
      .prefix('products')
      .as('products')
      .use(middleware.auth())

    // Customers (profile + computed balance/ledger)
    router
      .group(() => {
        router.get('/', [controllers.Customers, 'index'])
        router.get('/:id', [controllers.Customers, 'show'])
        router.get('/:id/balance', [controllers.Customers, 'balance'])
        router.get('/:id/ledger', [controllers.Customers, 'ledger'])
        router.post('/', [controllers.Customers, 'store']).use(middleware.adminOnly())
        router.put('/:id', [controllers.Customers, 'update']).use(middleware.adminOnly())
      })
      .prefix('customers')
      .as('customers')
      .use(middleware.auth())

    // Jar movements (deliveries / empty collections) — driver or admin
    router
      .group(() => {
        router.get('/', [controllers.JarTransactions, 'index'])
        router.post('/', [controllers.JarTransactions, 'store'])
      })
      .prefix('jar-transactions')
      .as('jarTransactions')
      .use(middleware.auth())

    // Payments (admin/office records deposits & collections)
    router
      .group(() => {
        router.get('/', [controllers.PaymentTransactions, 'index'])
        router.post('/', [controllers.PaymentTransactions, 'store'])
      })
      .prefix('payment-transactions')
      .as('paymentTransactions')
      .use([middleware.auth(), middleware.adminOnly()])
  })
  .prefix('/api/v1')
