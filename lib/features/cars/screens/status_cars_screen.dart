import 'package:flutter/material.dart';

import '../models/car.dart';
import '../widgets/car_tile.dart';
import '../../../shared/widgets/empty_state.dart';

class StatusCarsScreen extends StatelessWidget {
  const StatusCarsScreen({
    super.key,
    required this.status,
    required this.cars,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.icon,
    required this.onCreateCar,
    required this.onViewCar,
    required this.onEditCar,
    required this.onDeleteCar,
    required this.onToggleArchive,
  });

  final CarStatus status;
  final List<Car> cars;
  final String emptyTitle;
  final String emptyMessage;
  final IconData icon;
  final VoidCallback onCreateCar;
  final ValueChanged<Car> onViewCar;
  final ValueChanged<Car> onEditCar;
  final ValueChanged<Car> onDeleteCar;
  final ValueChanged<Car> onToggleArchive;

  @override
  Widget build(BuildContext context) {
    final filtered = cars
        .where((car) => car.status == status)
        .toList(growable: false);

    if (filtered.isEmpty) {
      return EmptyState(
        icon: icon,
        title: emptyTitle,
        message: emptyMessage,
        actionLabel: 'Добавить автомобиль',
        onAction: onCreateCar,
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final car = filtered[index];
        return CarTile(
          car: car,
          onTap: () => onViewCar(car),
          onEdit: () => onEditCar(car),
          onDelete: () => onDeleteCar(car),
          onToggleArchive: () => onToggleArchive(car),
        );
      },
    );
  }
}
