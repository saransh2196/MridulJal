/* eslint-disable prettier/prettier */
import type { routes } from './index.ts'

export interface ApiDefinition {
  auth: {
    newAccount: {
      store: typeof routes['auth.new_account.store']
    }
    accessTokens: {
      store: typeof routes['auth.access_tokens.store']
    }
  }
  profile: {
    profile: {
      show: typeof routes['profile.profile.show']
    }
    accessTokens: {
      destroy: typeof routes['profile.access_tokens.destroy']
    }
  }
  vehicles: {
    vehicles: {
      index: typeof routes['vehicles.vehicles.index']
      show: typeof routes['vehicles.vehicles.show']
      store: typeof routes['vehicles.vehicles.store']
      update: typeof routes['vehicles.vehicles.update']
    }
    vehicleAssignments: {
      assignArea: typeof routes['vehicles.vehicle_assignments.assign_area']
      assignDriver: typeof routes['vehicles.vehicle_assignments.assign_driver']
    }
  }
  drivers: {
    drivers: {
      index: typeof routes['drivers.drivers.index']
      store: typeof routes['drivers.drivers.store']
      myRoute: typeof routes['drivers.drivers.my_route']
    }
  }
  products: {
    products: {
      index: typeof routes['products.products.index']
      show: typeof routes['products.products.show']
      store: typeof routes['products.products.store']
      update: typeof routes['products.products.update']
      adjustStock: typeof routes['products.products.adjust_stock']
    }
  }
  customers: {
    customers: {
      index: typeof routes['customers.customers.index']
      show: typeof routes['customers.customers.show']
      balance: typeof routes['customers.customers.balance']
      ledger: typeof routes['customers.customers.ledger']
      store: typeof routes['customers.customers.store']
      update: typeof routes['customers.customers.update']
    }
  }
  jarTransactions: {
    jarTransactions: {
      index: typeof routes['jarTransactions.jar_transactions.index']
      store: typeof routes['jarTransactions.jar_transactions.store']
    }
  }
  paymentTransactions: {
    paymentTransactions: {
      index: typeof routes['paymentTransactions.payment_transactions.index']
      store: typeof routes['paymentTransactions.payment_transactions.store']
    }
  }
}
