import 'package:flutter/material.dart';

import '../models/car.dart';
import 'status_cars_screen.dart';

class ActiveCarsScreen extends StatelessWidget {
  const ActiveCarsScreen({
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
      status: CarStatus.active,
      cars: cars,
      icon: Icons.directions_car_filled_outlined,
      emptyTitle: 'Нет действующих автомобилей',
      emptyMessage:
          'Перенесите автомобили из архива или добавьте новые записи, чтобы отслеживать парк.',
      onCreateCar: onCreateCar,
      onViewCar: onViewCar,
      onEditCar: onEditCar,
      onDeleteCar: onDeleteCar,
      onToggleArchive: onToggleArchive,
    );
  }
}
