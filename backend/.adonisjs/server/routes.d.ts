import '@adonisjs/core/types/http'

type ParamValue = string | number | bigint | boolean

export type ScannedRoutes = {
  ALL: {
    'auth.new_account.store': { paramsTuple?: []; params?: {} }
    'auth.access_tokens.store': { paramsTuple?: []; params?: {} }
    'profile.profile.show': { paramsTuple?: []; params?: {} }
    'profile.access_tokens.destroy': { paramsTuple?: []; params?: {} }
    'vehicles.vehicles.index': { paramsTuple?: []; params?: {} }
    'vehicles.vehicles.show': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'vehicles.vehicles.store': { paramsTuple?: []; params?: {} }
    'vehicles.vehicles.update': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'vehicles.vehicle_assignments.assign_area': { paramsTuple?: []; params?: {} }
    'vehicles.vehicle_assignments.assign_driver': { paramsTuple?: []; params?: {} }
    'drivers.drivers.index': { paramsTuple?: []; params?: {} }
    'drivers.drivers.store': { paramsTuple?: []; params?: {} }
    'drivers.drivers.my_route': { paramsTuple?: []; params?: {} }
    'products.products.index': { paramsTuple?: []; params?: {} }
    'products.products.show': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'products.products.store': { paramsTuple?: []; params?: {} }
    'products.products.update': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'products.products.adjust_stock': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'customers.customers.index': { paramsTuple?: []; params?: {} }
    'customers.customers.show': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'customers.customers.balance': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'customers.customers.ledger': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'customers.customers.store': { paramsTuple?: []; params?: {} }
    'customers.customers.update': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'jarTransactions.jar_transactions.index': { paramsTuple?: []; params?: {} }
    'jarTransactions.jar_transactions.store': { paramsTuple?: []; params?: {} }
    'paymentTransactions.payment_transactions.index': { paramsTuple?: []; params?: {} }
    'paymentTransactions.payment_transactions.store': { paramsTuple?: []; params?: {} }
  }
  GET: {
    'profile.profile.show': { paramsTuple?: []; params?: {} }
    'vehicles.vehicles.index': { paramsTuple?: []; params?: {} }
    'vehicles.vehicles.show': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'drivers.drivers.index': { paramsTuple?: []; params?: {} }
    'drivers.drivers.my_route': { paramsTuple?: []; params?: {} }
    'products.products.index': { paramsTuple?: []; params?: {} }
    'products.products.show': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'customers.customers.index': { paramsTuple?: []; params?: {} }
    'customers.customers.show': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'customers.customers.balance': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'customers.customers.ledger': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'jarTransactions.jar_transactions.index': { paramsTuple?: []; params?: {} }
    'paymentTransactions.payment_transactions.index': { paramsTuple?: []; params?: {} }
  }
  HEAD: {
    'profile.profile.show': { paramsTuple?: []; params?: {} }
    'vehicles.vehicles.index': { paramsTuple?: []; params?: {} }
    'vehicles.vehicles.show': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'drivers.drivers.index': { paramsTuple?: []; params?: {} }
    'drivers.drivers.my_route': { paramsTuple?: []; params?: {} }
    'products.products.index': { paramsTuple?: []; params?: {} }
    'products.products.show': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'customers.customers.index': { paramsTuple?: []; params?: {} }
    'customers.customers.show': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'customers.customers.balance': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'customers.customers.ledger': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'jarTransactions.jar_transactions.index': { paramsTuple?: []; params?: {} }
    'paymentTransactions.payment_transactions.index': { paramsTuple?: []; params?: {} }
  }
  POST: {
    'auth.new_account.store': { paramsTuple?: []; params?: {} }
    'auth.access_tokens.store': { paramsTuple?: []; params?: {} }
    'profile.access_tokens.destroy': { paramsTuple?: []; params?: {} }
    'vehicles.vehicles.store': { paramsTuple?: []; params?: {} }
    'vehicles.vehicle_assignments.assign_area': { paramsTuple?: []; params?: {} }
    'vehicles.vehicle_assignments.assign_driver': { paramsTuple?: []; params?: {} }
    'drivers.drivers.store': { paramsTuple?: []; params?: {} }
    'products.products.store': { paramsTuple?: []; params?: {} }
    'products.products.adjust_stock': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'customers.customers.store': { paramsTuple?: []; params?: {} }
    'jarTransactions.jar_transactions.store': { paramsTuple?: []; params?: {} }
    'paymentTransactions.payment_transactions.store': { paramsTuple?: []; params?: {} }
  }
  PUT: {
    'vehicles.vehicles.update': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'products.products.update': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
    'customers.customers.update': { paramsTuple: [ParamValue]; params: {'id': ParamValue} }
  }
}
declare module '@adonisjs/core/types/http' {
  export interface RoutesList extends ScannedRoutes {}
}