import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:car_utils/car_utils.dart';
import 'package:flutter/material.dart';

import '../models/car.dart';

class CarTile extends StatelessWidget {
  const CarTile({
    super.key,
    required this.car,
    this.onTap,
    this.onEdit,
    this.onDelete,
    this.onToggleArchive,
  });

  final Car car;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onToggleArchive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusLabel = car.status.label;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _CarImage(imageUrl: car.imageUrl, brand: car.brand),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      car.displayName,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 12,
                      runSpacing: 4,
                      children: [
                        _buildChip(
                          context,
                          icon: Icons.calendar_today_outlined,
                          label: car.year.toString(),
                        ),
                        _buildChip(
                          context,
                          icon: Icons.speed_outlined,
                          label: formatMileage(car.mileage),
                        ),
                        _buildChip(
                          context,
                          icon: Icons.fact_check_outlined,
                          label: statusLabel,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Владелец: ',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'VIN: ',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: 'Изменить карточку',
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: onEdit,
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
                    onPressed: onToggleArchive,
                  ),
                  IconButton(
                    tooltip: 'Удалить',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: onDelete,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChip(
    BuildContext context, {
    required IconData icon,
    required String label,
  }) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 6),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _CarImage extends StatelessWidget {
  const _CarImage({
    required this.imageUrl,
    required this.brand,
  });

  final String? imageUrl;
  final String brand;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(16);
    if (imageUrl == null || imageUrl!.isEmpty) {
      return _FallbackAvatar(brand: brand);
    }

    return ClipRRect(
      borderRadius: radius,
      child: SizedBox(
        height: 80,
        width: 120,
        child: CachedNetworkImage(
          imageUrl: imageUrl!,
          fit: BoxFit.cover,
          placeholder: (context, url) => const Center(
            child: SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
          errorWidget: (context, url, error) => _FallbackAvatar(brand: brand),
        ),
      ),
    );
  }
}

class _FallbackAvatar extends StatelessWidget {
  const _FallbackAvatar({required this.brand});

  final String brand;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final initials = _buildInitials(brand);
    return Container(
      height: 80,
      width: 120,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        initials,
        style: theme.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.onPrimaryContainer,
        ),
      ),
    );
  }

  String _buildInitials(String brand) {
    if (brand.isEmpty) return '??';
    final trimmed = brand.trim();
    if (trimmed.isEmpty) return '??';
    final segments = trimmed.split(RegExp(r'\s+'));
    if (segments.length == 1) {
      final display = segments.first;
      final count = min(2, display.length);
      return display.substring(0, count).toUpperCase();
    }
    final first = segments.first.substring(0, 1);
    final last = segments.last.substring(0, 1);
    return (first + last).toUpperCase();
  }
}
