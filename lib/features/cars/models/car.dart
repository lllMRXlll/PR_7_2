import 'package:equatable/equatable.dart';

/// Data model that describes a single vehicle inside the catalog.
class Car extends Equatable {
  const Car({
    required this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.vin,
    required this.mileage,
    required this.status,
    required this.owner,
    required this.registrationDate,
    this.lastServiceDate,
    this.notes,
    this.imageUrl,
  });

  final String id;
  final String brand;
  final String model;
  final int year;
  final String vin;
  final int mileage;
  final CarStatus status;
  final String owner;
  final DateTime registrationDate;
  final DateTime? lastServiceDate;
  final String? notes;
  final String? imageUrl;

  String get displayName => ' ';

  @override
  List<Object?> get props => [
        id,
        brand,
        model,
        year,
        vin,
        mileage,
        status,
        owner,
        registrationDate,
        lastServiceDate,
        notes,
        imageUrl,
      ];

  Car copyWith({
    String? id,
    String? brand,
    String? model,
    int? year,
    String? vin,
    int? mileage,
    CarStatus? status,
    String? owner,
    DateTime? registrationDate,
    DateTime? lastServiceDate,
    String? notes,
    String? imageUrl,
  }) {
    return Car(
      id: id ?? this.id,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      year: year ?? this.year,
      vin: vin ?? this.vin,
      mileage: mileage ?? this.mileage,
      status: status ?? this.status,
      owner: owner ?? this.owner,
      registrationDate: registrationDate ?? this.registrationDate,
      lastServiceDate: lastServiceDate ?? this.lastServiceDate,
      notes: notes ?? this.notes,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}

/// Represents the lifecycle status of the vehicle.
enum CarStatus {
  active,
  inService,
  archived,
}

extension CarStatusX on CarStatus {
  String get label {
    switch (this) {
      case CarStatus.active:
        return 'В эксплуатации';
      case CarStatus.inService:
        return 'На сервисе';
      case CarStatus.archived:
        return 'Списан';
    }
  }
}
