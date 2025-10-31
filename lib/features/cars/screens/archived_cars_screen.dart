import 'package:flutter/material.dart';

import '../models/car.dart';
import 'status_cars_screen.dart';

class ArchivedCarsScreen extends StatelessWidget {
  const ArchivedCarsScreen({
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
      status: CarStatus.archived,
      cars: cars,
      icon: Icons.archive_outlined,
      emptyTitle: 'Архив пуст',
      emptyMessage:
          'Перенесите сюда автомобили, которые больше не используются, чтобы сохранять историю эксплуатации.',
      onCreateCar: onCreateCar,
      onViewCar: onViewCar,
      onEditCar: onEditCar,
      onDeleteCar: onDeleteCar,
      onToggleArchive: onToggleArchive,
    );
  }
}
