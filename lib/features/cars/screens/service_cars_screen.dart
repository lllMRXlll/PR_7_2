import 'package:flutter/material.dart';

import '../models/car.dart';
import 'status_cars_screen.dart';

class ServiceCarsScreen extends StatelessWidget {
  const ServiceCarsScreen({
    super.key,
    required this.cars,
    required this.onCreateCar,
    required this.onViewCar,
    required this.onEditCar,
    required this.onDeleteCar,
    required this.onToggleArchive,
  });

  final List<Car> cars;
  final VoidCallback onCreateCar;
  final ValueChanged<Car> onViewCar;
  final ValueChanged<Car> onEditCar;
  final ValueChanged<Car> onDeleteCar;
  final ValueChanged<Car> onToggleArchive;

  @override
  Widget build(BuildContext context) {
    return StatusCarsScreen(
      status: CarStatus.inService,
      cars: cars,
      icon: Icons.handyman_outlined,
      emptyTitle: 'Нет автомобилей на сервисе',
      emptyMessage:
          'Все автомобили находятся в строю. Добавьте запись, чтобы отслеживать сервисные работы.',
      onCreateCar: onCreateCar,
      onViewCar: onViewCar,
      onEditCar: onEditCar,
      onDeleteCar: onDeleteCar,
      onToggleArchive: onToggleArchive,
    );
  }
}

