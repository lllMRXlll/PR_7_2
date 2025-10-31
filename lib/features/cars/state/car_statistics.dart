import '../models/car.dart';

/// Calculates aggregate statistics across the fleet.
class CarStatistics {
  CarStatistics({
    required this.totalCars,
    required this.activeCars,
    required this.inServiceCars,
    required this.archivedCars,
    required this.averageMileage,
    required this.recentCars,
  });

  factory CarStatistics.fromCars(List<Car> cars) {
    var active = 0;
    var inService = 0;
    var archived = 0;
    var mileageSum = 0;

    for (final car in cars) {
      mileageSum += car.mileage;
      switch (car.status) {
        case CarStatus.active:
          active++;
          break;
        case CarStatus.inService:
          inService++;
          break;
        case CarStatus.archived:
          archived++;
          break;
      }
    }

    final sortedByRegistration = List<Car>.from(cars)
      ..sort(
        (a, b) => b.registrationDate.compareTo(a.registrationDate),
      );

    return CarStatistics(
      totalCars: cars.length,
      activeCars: active,
      inServiceCars: inService,
      archivedCars: archived,
      averageMileage: cars.isEmpty ? 0 : mileageSum / cars.length,
      recentCars: sortedByRegistration.take(3).toList(growable: false),
    );
  }

  final int totalCars;
  final int activeCars;
  final int inServiceCars;
  final int archivedCars;
  final double averageMileage;
  final List<Car> recentCars;
}
