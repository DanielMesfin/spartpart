class Garage {
  final String id;
  final String name;
  final List<Vehicle> vehicles;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Garage({
    required this.id,
    required this.name,
    required this.vehicles,
    this.createdAt,
    this.updatedAt,
  });

  // Convert Garage to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'vehicles': vehicles.map((v) => v.toJson()).toList(),
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  // Create Garage from JSON
  factory Garage.fromJson(Map<String, dynamic> json) {
    return Garage(
      id: json['id'] as String,
      name: json['name'] as String,
      vehicles: (json['vehicles'] as List)
          .map((v) => Vehicle.fromJson(v as Map<String, dynamic>))
          .toList(),
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt'] as String) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt'] as String) : null,
    );
  }

  // Create a copy of the Garage with some fields updated
  Garage copyWith({
    String? id,
    String? name,
    List<Vehicle>? vehicles,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Garage(
      id: id ?? this.id,
      name: name ?? this.name,
      vehicles: vehicles ?? this.vehicles,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class Vehicle {
  final String id;
  final String make;
  final String model;
  final int year;
  final String licensePlate;
  final String? vin;
  final String? color;
  final String? notes;
  final DateTime? lastService;
  final DateTime? nextService;
  final int? mileage;
  final String? fuelType;
  final String? transmissionType;
  final String? engineSize;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Vehicle({
    required this.id,
    required this.make,
    required this.model,
    required this.year,
    required this.licensePlate,
    this.vin,
    this.color,
    this.notes,
    this.lastService,
    this.nextService,
    this.mileage,
    this.fuelType,
    this.transmissionType,
    this.engineSize,
    this.createdAt,
    this.updatedAt,
  });

  // Get full vehicle name
  String get fullName => '$year $make $model';

  // Convert Vehicle to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'make': make,
      'model': model,
      'year': year,
      'licensePlate': licensePlate,
      'vin': vin,
      'color': color,
      'notes': notes,
      'lastService': lastService?.toIso8601String(),
      'nextService': nextService?.toIso8601String(),
      'mileage': mileage,
      'fuelType': fuelType,
      'transmissionType': transmissionType,
      'engineSize': engineSize,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  // Create Vehicle from JSON
  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'] as String,
      make: json['make'] as String,
      model: json['model'] as String,
      year: json['year'] as int,
      licensePlate: json['licensePlate'] as String,
      vin: json['vin'] as String?,
      color: json['color'] as String?,
      notes: json['notes'] as String?,
      lastService: json['lastService'] != null ? DateTime.parse(json['lastService'] as String) : null,
      nextService: json['nextService'] != null ? DateTime.parse(json['nextService'] as String) : null,
      mileage: json['mileage'] as int?,
      fuelType: json['fuelType'] as String?,
      transmissionType: json['transmissionType'] as String?,
      engineSize: json['engineSize'] as String?,
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt'] as String) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt'] as String) : null,
    );
  }

  // Create a copy of the Vehicle with some fields updated
  Vehicle copyWith({
    String? id,
    String? make,
    String? model,
    int? year,
    String? licensePlate,
    String? vin,
    String? color,
    String? notes,
    DateTime? lastService,
    DateTime? nextService,
    int? mileage,
    String? fuelType,
    String? transmissionType,
    String? engineSize,
  }) {
    return Vehicle(
      id: id ?? this.id,
      make: make ?? this.make,
      model: model ?? this.model,
      year: year ?? this.year,
      licensePlate: licensePlate ?? this.licensePlate,
      vin: vin ?? this.vin,
      color: color ?? this.color,
      notes: notes ?? this.notes,
      lastService: lastService ?? this.lastService,
      nextService: nextService ?? this.nextService,
      mileage: mileage ?? this.mileage,
      fuelType: fuelType ?? this.fuelType,
      transmissionType: transmissionType ?? this.transmissionType,
      engineSize: engineSize ?? this.engineSize,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
