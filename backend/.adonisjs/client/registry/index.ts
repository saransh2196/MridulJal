/* eslint-disable prettier/prettier */
import type { AdonisEndpoint } from '@tuyau/core/types'
import type { Registry } from './schema.d.ts'
import type { ApiDefinition } from './tree.d.ts'

const placeholder: any = {}

const routes = {
  'auth.new_account.store': {
    methods: ["POST"],
    pattern: '/api/v1/auth/signup',
    tokens: [{"old":"/api/v1/auth/signup","type":0,"val":"api","end":""},{"old":"/api/v1/auth/signup","type":0,"val":"v1","end":""},{"old":"/api/v1/auth/signup","type":0,"val":"auth","end":""},{"old":"/api/v1/auth/signup","type":0,"val":"signup","end":""}],
    types: placeholder as Registry['auth.new_account.store']['types'],
  },
  'auth.access_tokens.store': {
    methods: ["POST"],
    pattern: '/api/v1/auth/login',
    tokens: [{"old":"/api/v1/auth/login","type":0,"val":"api","end":""},{"old":"/api/v1/auth/login","type":0,"val":"v1","end":""},{"old":"/api/v1/auth/login","type":0,"val":"auth","end":""},{"old":"/api/v1/auth/login","type":0,"val":"login","end":""}],
    types: placeholder as Registry['auth.access_tokens.store']['types'],
  },
  'profile.profile.show': {
    methods: ["GET","HEAD"],
    pattern: '/api/v1/account/profile',
    tokens: [{"old":"/api/v1/account/profile","type":0,"val":"api","end":""},{"old":"/api/v1/account/profile","type":0,"val":"v1","end":""},{"old":"/api/v1/account/profile","type":0,"val":"account","end":""},{"old":"/api/v1/account/profile","type":0,"val":"profile","end":""}],
    types: placeholder as Registry['profile.profile.show']['types'],
  },
  'profile.access_tokens.destroy': {
    methods: ["POST"],
    pattern: '/api/v1/account/logout',
    tokens: [{"old":"/api/v1/account/logout","type":0,"val":"api","end":""},{"old":"/api/v1/account/logout","type":0,"val":"v1","end":""},{"old":"/api/v1/account/logout","type":0,"val":"account","end":""},{"old":"/api/v1/account/logout","type":0,"val":"logout","end":""}],
    types: placeholder as Registry['profile.access_tokens.destroy']['types'],
  },
  'vehicles.vehicles.index': {
    methods: ["GET","HEAD"],
    pattern: '/api/v1/vehicles',
    tokens: [{"old":"/api/v1/vehicles","type":0,"val":"api","end":""},{"old":"/api/v1/vehicles","type":0,"val":"v1","end":""},{"old":"/api/v1/vehicles","type":0,"val":"vehicles","end":""}],
    types: placeholder as Registry['vehicles.vehicles.index']['types'],
  },
  'vehicles.vehicles.show': {
    methods: ["GET","HEAD"],
    pattern: '/api/v1/vehicles/:id',
    tokens: [{"old":"/api/v1/vehicles/:id","type":0,"val":"api","end":""},{"old":"/api/v1/vehicles/:id","type":0,"val":"v1","end":""},{"old":"/api/v1/vehicles/:id","type":0,"val":"vehicles","end":""},{"old":"/api/v1/vehicles/:id","type":1,"val":"id","end":""}],
    types: placeholder as Registry['vehicles.vehicles.show']['types'],
  },
  'vehicles.vehicles.store': {
    methods: ["POST"],
    pattern: '/api/v1/vehicles',
    tokens: [{"old":"/api/v1/vehicles","type":0,"val":"api","end":""},{"old":"/api/v1/vehicles","type":0,"val":"v1","end":""},{"old":"/api/v1/vehicles","type":0,"val":"vehicles","end":""}],
    types: placeholder as Registry['vehicles.vehicles.store']['types'],
  },
  'vehicles.vehicles.update': {
    methods: ["PUT"],
    pattern: '/api/v1/vehicles/:id',
    tokens: [{"old":"/api/v1/vehicles/:id","type":0,"val":"api","end":""},{"old":"/api/v1/vehicles/:id","type":0,"val":"v1","end":""},{"old":"/api/v1/vehicles/:id","type":0,"val":"vehicles","end":""},{"old":"/api/v1/vehicles/:id","type":1,"val":"id","end":""}],
    types: placeholder as Registry['vehicles.vehicles.update']['types'],
  },
  'vehicles.vehicle_assignments.assign_area': {
    methods: ["POST"],
    pattern: '/api/v1/vehicles/assign-area',
    tokens: [{"old":"/api/v1/vehicles/assign-area","type":0,"val":"api","end":""},{"old":"/api/v1/vehicles/assign-area","type":0,"val":"v1","end":""},{"old":"/api/v1/vehicles/assign-area","type":0,"val":"vehicles","end":""},{"old":"/api/v1/vehicles/assign-area","type":0,"val":"assign-area","end":""}],
    types: placeholder as Registry['vehicles.vehicle_assignments.assign_area']['types'],
  },
  'vehicles.vehicle_assignments.assign_driver': {
    methods: ["POST"],
    pattern: '/api/v1/vehicles/assign-driver',
    tokens: [{"old":"/api/v1/vehicles/assign-driver","type":0,"val":"api","end":""},{"old":"/api/v1/vehicles/assign-driver","type":0,"val":"v1","end":""},{"old":"/api/v1/vehicles/assign-driver","type":0,"val":"vehicles","end":""},{"old":"/api/v1/vehicles/assign-driver","type":0,"val":"assign-driver","end":""}],
    types: placeholder as Registry['vehicles.vehicle_assignments.assign_driver']['types'],
  },
  'drivers.drivers.index': {
    methods: ["GET","HEAD"],
    pattern: '/api/v1/drivers',
    tokens: [{"old":"/api/v1/drivers","type":0,"val":"api","end":""},{"old":"/api/v1/drivers","type":0,"val":"v1","end":""},{"old":"/api/v1/drivers","type":0,"val":"drivers","end":""}],
    types: placeholder as Registry['drivers.drivers.index']['types'],
  },
  'drivers.drivers.store': {
    methods: ["POST"],
    pattern: '/api/v1/drivers',
    tokens: [{"old":"/api/v1/drivers","type":0,"val":"api","end":""},{"old":"/api/v1/drivers","type":0,"val":"v1","end":""},{"old":"/api/v1/drivers","type":0,"val":"drivers","end":""}],
    types: placeholder as Registry['drivers.drivers.store']['types'],
  },
  'drivers.drivers.my_route': {
    methods: ["GET","HEAD"],
    pattern: '/api/v1/drivers/me/route',
    tokens: [{"old":"/api/v1/drivers/me/route","type":0,"val":"api","end":""},{"old":"/api/v1/drivers/me/route","type":0,"val":"v1","end":""},{"old":"/api/v1/drivers/me/route","type":0,"val":"drivers","end":""},{"old":"/api/v1/drivers/me/route","type":0,"val":"me","end":""},{"old":"/api/v1/drivers/me/route","type":0,"val":"route","end":""}],
    types: placeholder as Registry['drivers.drivers.my_route']['types'],
  },
  'products.products.index': {
    methods: ["GET","HEAD"],
    pattern: '/api/v1/products',
    tokens: [{"old":"/api/v1/products","type":0,"val":"api","end":""},{"old":"/api/v1/products","type":0,"val":"v1","end":""},{"old":"/api/v1/products","type":0,"val":"products","end":""}],
    types: placeholder as Registry['products.products.index']['types'],
  },
  'products.products.show': {
    methods: ["GET","HEAD"],
    pattern: '/api/v1/products/:id',
    tokens: [{"old":"/api/v1/products/:id","type":0,"val":"api","end":""},{"old":"/api/v1/products/:id","type":0,"val":"v1","end":""},{"old":"/api/v1/products/:id","type":0,"val":"products","end":""},{"old":"/api/v1/products/:id","type":1,"val":"id","end":""}],
    types: placeholder as Registry['products.products.show']['types'],
  },
  'products.products.store': {
    methods: ["POST"],
    pattern: '/api/v1/products',
    tokens: [{"old":"/api/v1/products","type":0,"val":"api","end":""},{"old":"/api/v1/products","type":0,"val":"v1","end":""},{"old":"/api/v1/products","type":0,"val":"products","end":""}],
    types: placeholder as Registry['products.products.store']['types'],
  },
  'products.products.update': {
    methods: ["PUT"],
    pattern: '/api/v1/products/:id',
    tokens: [{"old":"/api/v1/products/:id","type":0,"val":"api","end":""},{"old":"/api/v1/products/:id","type":0,"val":"v1","end":""},{"old":"/api/v1/products/:id","type":0,"val":"products","end":""},{"old":"/api/v1/products/:id","type":1,"val":"id","end":""}],
    types: placeholder as Registry['products.products.update']['types'],
  },
  'products.products.adjust_stock': {
    methods: ["POST"],
    pattern: '/api/v1/products/:id/adjust-stock',
    tokens: [{"old":"/api/v1/products/:id/adjust-stock","type":0,"val":"api","end":""},{"old":"/api/v1/products/:id/adjust-stock","type":0,"val":"v1","end":""},{"old":"/api/v1/products/:id/adjust-stock","type":0,"val":"products","end":""},{"old":"/api/v1/products/:id/adjust-stock","type":1,"val":"id","end":""},{"old":"/api/v1/products/:id/adjust-stock","type":0,"val":"adjust-stock","end":""}],
    types: placeholder as Registry['products.products.adjust_stock']['types'],
  },
  'customers.customers.index': {
    methods: ["GET","HEAD"],
    pattern: '/api/v1/customers',
    tokens: [{"old":"/api/v1/customers","type":0,"val":"api","end":""},{"old":"/api/v1/customers","type":0,"val":"v1","end":""},{"old":"/api/v1/customers","type":0,"val":"customers","end":""}],
    types: placeholder as Registry['customers.customers.index']['types'],
  },
  'customers.customers.show': {
    methods: ["GET","HEAD"],
    pattern: '/api/v1/customers/:id',
    tokens: [{"old":"/api/v1/customers/:id","type":0,"val":"api","end":""},{"old":"/api/v1/customers/:id","type":0,"val":"v1","end":""},{"old":"/api/v1/customers/:id","type":0,"val":"customers","end":""},{"old":"/api/v1/customers/:id","type":1,"val":"id","end":""}],
    types: placeholder as Registry['customers.customers.show']['types'],
  },
  'customers.customers.balance': {
    methods: ["GET","HEAD"],
    pattern: '/api/v1/customers/:id/balance',
    tokens: [{"old":"/api/v1/customers/:id/balance","type":0,"val":"api","end":""},{"old":"/api/v1/customers/:id/balance","type":0,"val":"v1","end":""},{"old":"/api/v1/customers/:id/balance","type":0,"val":"customers","end":""},{"old":"/api/v1/customers/:id/balance","type":1,"val":"id","end":""},{"old":"/api/v1/customers/:id/balance","type":0,"val":"balance","end":""}],
    types: placeholder as Registry['customers.customers.balance']['types'],
  },
  'customers.customers.ledger': {
    methods: ["GET","HEAD"],
    pattern: '/api/v1/customers/:id/ledger',
    tokens: [{"old":"/api/v1/customers/:id/ledger","type":0,"val":"api","end":""},{"old":"/api/v1/customers/:id/ledger","type":0,"val":"v1","end":""},{"old":"/api/v1/customers/:id/ledger","type":0,"val":"customers","end":""},{"old":"/api/v1/customers/:id/ledger","type":1,"val":"id","end":""},{"old":"/api/v1/customers/:id/ledger","type":0,"val":"ledger","end":""}],
    types: placeholder as Registry['customers.customers.ledger']['types'],
  },
  'customers.customers.store': {
    methods: ["POST"],
    pattern: '/api/v1/customers',
    tokens: [{"old":"/api/v1/customers","type":0,"val":"api","end":""},{"old":"/api/v1/customers","type":0,"val":"v1","end":""},{"old":"/api/v1/customers","type":0,"val":"customers","end":""}],
    types: placeholder as Registry['customers.customers.store']['types'],
  },
  'customers.customers.update': {
    methods: ["PUT"],
    pattern: '/api/v1/customers/:id',
    tokens: [{"old":"/api/v1/customers/:id","type":0,"val":"api","end":""},{"old":"/api/v1/customers/:id","type":0,"val":"v1","end":""},{"old":"/api/v1/customers/:id","type":0,"val":"customers","end":""},{"old":"/api/v1/customers/:id","type":1,"val":"id","end":""}],
    types: placeholder as Registry['customers.customers.update']['types'],
  },
  'jarTransactions.jar_transactions.index': {
    methods: ["GET","HEAD"],
    pattern: '/api/v1/jar-transactions',
    tokens: [{"old":"/api/v1/jar-transactions","type":0,"val":"api","end":""},{"old":"/api/v1/jar-transactions","type":0,"val":"v1","end":""},{"old":"/api/v1/jar-transactions","type":0,"val":"jar-transactions","end":""}],
    types: placeholder as Registry['jarTransactions.jar_transactions.index']['types'],
  },
  'jarTransactions.jar_transactions.store': {
    methods: ["POST"],
    pattern: '/api/v1/jar-transactions',
    tokens: [{"old":"/api/v1/jar-transactions","type":0,"val":"api","end":""},{"old":"/api/v1/jar-transactions","type":0,"val":"v1","end":""},{"old":"/api/v1/jar-transactions","type":0,"val":"jar-transactions","end":""}],
    types: placeholder as Registry['jarTransactions.jar_transactions.store']['types'],
  },
  'paymentTransactions.payment_transactions.index': {
    methods: ["GET","HEAD"],
    pattern: '/api/v1/payment-transactions',
    tokens: [{"old":"/api/v1/payment-transactions","type":0,"val":"api","end":""},{"old":"/api/v1/payment-transactions","type":0,"val":"v1","end":""},{"old":"/api/v1/payment-transactions","type":0,"val":"payment-transactions","end":""}],
    types: placeholder as Registry['paymentTransactions.payment_transactions.index']['types'],
  },
  'paymentTransactions.payment_transactions.store': {
    methods: ["POST"],
    pattern: '/api/v1/payment-transactions',
    tokens: [{"old":"/api/v1/payment-transactions","type":0,"val":"api","end":""},{"old":"/api/v1/payment-transactions","type":0,"val":"v1","end":""},{"old":"/api/v1/payment-transactions","type":0,"val":"payment-transactions","end":""}],
    types: placeholder as Registry['paymentTransactions.payment_transactions.store']['types'],
  },
} as const satisfies Record<string, AdonisEndpoint>

export { routes }

export const registry = {
  routes,
  $tree: {} as ApiDefinition,
}

declare module '@tuyau/core/types' {
  export interface UserRegistry {
    routes: typeof routes
    $tree: ApiDefinition
  }
}
