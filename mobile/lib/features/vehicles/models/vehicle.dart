class Vehicle {
  Vehicle({required this.id, required this.registrationNumber, required this.label});

  factory Vehicle.fromJson(Map<String, dynamic> json) => Vehicle(
    id: json['id'] as int,
    registrationNumber: json['registrationNumber'] as String,
    label: json['label'] as String?,
  );

  final int id;
  final String registrationNumber;
  final String? label;

  String get displayName => label == null ? registrationNumber : '$registrationNumber ($label)';
}

class VehicleAreaAssignment {
  VehicleAreaAssignment({
    required this.id,
    required this.vehicleId,
    required this.area,
    required this.effectiveFrom,
    required this.effectiveTo,
  });

  factory VehicleAreaAssignment.fromJson(Map<String, dynamic> json) => VehicleAreaAssignment(
    id: json['id'] as int,
    vehicleId: json['vehicleId'] as int,
    area: json['area'] as String,
    effectiveFrom: json['effectiveFrom'] as String,
    effectiveTo: json['effectiveTo'] as String?,
  );

  final int id;
  final int vehicleId;
  final String area;
  final String effectiveFrom;
  final String? effectiveTo;

  bool get isActive => effectiveTo == null;
}

class VehicleDriverAssignment {
  VehicleDriverAssignment({
    required this.id,
    required this.vehicleId,
    required this.driverId,
    required this.driverName,
    required this.effectiveFrom,
    required this.effectiveTo,
  });

  factory VehicleDriverAssignment.fromJson(Map<String, dynamic> json) => VehicleDriverAssignment(
    id: json['id'] as int,
    vehicleId: json['vehicleId'] as int,
    driverId: json['driverId'] as int,
    driverName: (json['driver'] as Map<String, dynamic>?)?['fullName'] as String?,
    effectiveFrom: json['effectiveFrom'] as String,
    effectiveTo: json['effectiveTo'] as String?,
  );

  final int id;
  final int vehicleId;
  final int driverId;
  final String? driverName;
  final String effectiveFrom;
  final String? effectiveTo;

  bool get isActive => effectiveTo == null;
}
