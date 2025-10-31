import 'package:cached_network_image/cached_network_image.dart';
import 'package:car_utils/car_utils.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/car.dart';

class CarDetailScreen extends StatelessWidget {
  CarDetailScreen({
    super.key,
    required this.car,
    required this.onEditCar,
    required this.onDeleteCar,
    required this.onToggleArchive,
  }) : _dateFormat = DateFormat('dd.MM.yyyy');

  final Car car;
  final ValueChanged<Car> onEditCar;
  final ValueChanged<Car> onDeleteCar;
  final ValueChanged<Car> onToggleArchive;

  final DateFormat _dateFormat;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(car.displayName),
        actions: [
          IconButton(
            tooltip: 'Редактировать',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => onEditCar(car),
          ),
          IconButton(
            tooltip: car.status == CarStatus.archived
                ? 'Вернуть в строй'
                : 'Архивировать',
            icon: Icon(
              car.status == CarStatus.archived
                  ? Icons.unarchive_outlined
                  : Icons.archive_outlined,
            ),
            onPressed: () => onToggleArchive(car),
          ),
          IconButton(
            tooltip: 'Удалить',
            icon: const Icon(Icons.delete_outline),
            onPressed: () => onDeleteCar(car),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (car.imageUrl != null && car.imageUrl!.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: CachedNetworkImage(
                imageUrl: car.imageUrl!,
                height: 220,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  height: 220,
                  color: theme.colorScheme.surfaceContainerHighest,
                  child: const Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => Container(
                  height: 220,
                  color: theme.colorScheme.surfaceContainerHighest,
                  child: const Icon(Icons.directions_car_filled, size: 48),
                ),
              ),
            ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    car.displayName,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    ' • ',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.secondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 16,
                    runSpacing: 8,
                    children: [
                      _InfoChip(
                        icon: Icons.speed_outlined,
                        label: 'Пробег',
                        value: formatMileage(car.mileage),
                      ),
                      _InfoChip(
                        icon: Icons.calendar_today_outlined,
                        label: 'Дата постановки',
                        value: _dateFormat.format(car.registrationDate),
                      ),
                      if (car.lastServiceDate != null)
                        _InfoChip(
                          icon: Icons.build_circle_outlined,
                          label: 'Последний сервис',
                          value: _dateFormat.format(car.lastServiceDate!),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  leading: const Icon(Icons.badge_outlined),
                  title: const Text('VIN'),
                  subtitle: Text(car.vin),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.account_circle_outlined),
                  title: const Text('Ответственное лицо'),
                  subtitle: Text(car.owner),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.notes_outlined),
                  title: const Text('Примечания'),
                  subtitle: Text(
                    car.notes?.isNotEmpty == true ? car.notes! : 'Не указаны',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                value,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
