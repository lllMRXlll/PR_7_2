import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/car.dart';
import '../state/car_statistics.dart';
import '../widgets/car_tile.dart';
import '../widgets/statistics_card.dart';
import '../../../shared/widgets/empty_state.dart';

class CarDashboardScreen extends StatelessWidget {
  CarDashboardScreen({
    super.key,
    required this.statistics,
    required this.onCreateCar,
    required this.onViewCar,
    required this.onEditCar,
    required this.onDeleteCar,
    required this.onToggleArchive,
  }) : _numberFormat = NumberFormat.decimalPattern('ru');

  final CarStatistics statistics;
  final VoidCallback onCreateCar;
  final ValueChanged<Car> onViewCar;
  final ValueChanged<Car> onEditCar;
  final ValueChanged<Car> onDeleteCar;
  final ValueChanged<Car> onToggleArchive;

  final NumberFormat _numberFormat;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 120),
      children: [
        Text(
          'Сводная статистика',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          crossAxisCount: 2,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.55,
          children: [
            StatisticsCard(
              title: 'Всего автомобилей',
              value: statistics.totalCars.toString(),
              icon: Icons.directions_car_filled,
            ),
            StatisticsCard(
              title: 'В эксплуатации',
              value: statistics.activeCars.toString(),
              icon: Icons.local_shipping_outlined,
            ),
            StatisticsCard(
              title: 'На сервисе',
              value: statistics.inServiceCars.toString(),
              icon: Icons.handyman_outlined,
            ),
            StatisticsCard(
              title: 'В архиве',
              value: statistics.archivedCars.toString(),
              icon: Icons.archive_outlined,
            ),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(
                  Icons.speed_outlined,
                  color: theme.colorScheme.primary,
                  size: 32,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Средний пробег парка',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_numberFormat.format(statistics.averageMileage.round())} км',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                FilledButton.icon(
                  onPressed: onCreateCar,
                  icon: const Icon(Icons.add),
                  label: const Text('Новая карточка'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Последние добавленные',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        if (statistics.recentCars.isEmpty)
          EmptyState(
            icon: Icons.directions_car_outlined,
            title: 'Пока нет данных',
            message:
                'Добавьте записи об автомобилях, чтобы видеть историю и статистику.',
            actionLabel: 'Добавить автомобиль',
            onAction: onCreateCar,
          )
        else
          ...statistics.recentCars.map(
            (car) => CarTile(
              car: car,
              onTap: () => onViewCar(car),
              onEdit: () => onEditCar(car),
              onDelete: () => onDeleteCar(car),
              onToggleArchive: () => onToggleArchive(car),
            ),
          ),
      ],
    );
  }
}
