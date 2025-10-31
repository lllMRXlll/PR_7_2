import 'package:flutter/material.dart';

import '../../models/car.dart';
import '../../state/car_statistics.dart';
import '../active_cars_screen.dart';
import '../all_cars_screen.dart';
import '../archived_cars_screen.dart';
import '../dashboard_screen.dart';
import '../service_cars_screen.dart';

class VerticalDashboardScreen extends StatelessWidget {
  const VerticalDashboardScreen({
    super.key,
    required this.statistics,
    required this.onCreateCar,
    required this.onViewCar,
    required this.onEditCar,
    required this.onDeleteCar,
    required this.onToggleArchive,
  });

  static const routeName = '/vertical/dashboard';

  final CarStatistics statistics;
  final VoidCallback onCreateCar;
  final ValueChanged<Car> onViewCar;
  final ValueChanged<Car> onEditCar;
  final ValueChanged<Car> onDeleteCar;
  final ValueChanged<Car> onToggleArchive;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Сводная статистика'),
      ),
      body: CarDashboardScreen(
        statistics: statistics,
        onCreateCar: onCreateCar,
        onViewCar: onViewCar,
        onEditCar: onEditCar,
        onDeleteCar: onDeleteCar,
        onToggleArchive: onToggleArchive,
      ),
    );
  }
}

class VerticalAllCarsScreen extends StatelessWidget {
  const VerticalAllCarsScreen({
    super.key,
    required this.cars,
    required this.onCreateCar,
    required this.onViewCar,
    required this.onEditCar,
    required this.onDeleteCar,
    required this.onToggleArchive,
  });

  static const routeName = '/vertical/all';

  final List<Car> cars;
  final VoidCallback onCreateCar;
  final ValueChanged<Car> onViewCar;
  final ValueChanged<Car> onEditCar;
  final ValueChanged<Car> onDeleteCar;
  final ValueChanged<Car> onToggleArchive;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Все автомобили'),
      ),
      body: AllCarsScreen(
        cars: cars,
        onCreateCar: onCreateCar,
        onViewCar: onViewCar,
        onEditCar: onEditCar,
        onDeleteCar: onDeleteCar,
        onToggleArchive: onToggleArchive,
      ),
    );
  }
}

class VerticalActiveCarsScreen extends StatelessWidget {
  const VerticalActiveCarsScreen({
    super.key,
    required this.cars,
    required this.onCreateCar,
    required this.onViewCar,
    required this.onEditCar,
    required this.onDeleteCar,
    required this.onToggleArchive,
  });

  static const routeName = '/vertical/active';

  final List<Car> cars;
  final VoidCallback onCreateCar;
  final ValueChanged<Car> onViewCar;
  final ValueChanged<Car> onEditCar;
  final ValueChanged<Car> onDeleteCar;
  final ValueChanged<Car> onToggleArchive;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('В эксплуатации'),
      ),
      body: ActiveCarsScreen(
        cars: cars,
        onCreateCar: onCreateCar,
        onViewCar: onViewCar,
        onEditCar: onEditCar,
        onDeleteCar: onDeleteCar,
        onToggleArchive: onToggleArchive,
      ),
    );
  }
}

class VerticalServiceCarsScreen extends StatelessWidget {
  const VerticalServiceCarsScreen({
    super.key,
    required this.cars,
    required this.onCreateCar,
    required this.onViewCar,
    required this.onEditCar,
    required this.onDeleteCar,
    required this.onToggleArchive,
  });

  static const routeName = '/vertical/service';

  final List<Car> cars;
  final VoidCallback onCreateCar;
  final ValueChanged<Car> onViewCar;
  final ValueChanged<Car> onEditCar;
  final ValueChanged<Car> onDeleteCar;
  final ValueChanged<Car> onToggleArchive;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('На сервисе'),
      ),
      body: ServiceCarsScreen(
        cars: cars,
        onCreateCar: onCreateCar,
        onViewCar: onViewCar,
        onEditCar: onEditCar,
        onDeleteCar: onDeleteCar,
        onToggleArchive: onToggleArchive,
      ),
    );
  }
}

class VerticalArchivedCarsScreen extends StatelessWidget {
  const VerticalArchivedCarsScreen({
    super.key,
    required this.cars,
    required this.onCreateCar,
    required this.onViewCar,
    required this.onEditCar,
    required this.onDeleteCar,
    required this.onToggleArchive,
  });

  static const routeName = '/vertical/archived';

  final List<Car> cars;
  final VoidCallback onCreateCar;
  final ValueChanged<Car> onViewCar;
  final ValueChanged<Car> onEditCar;
  final ValueChanged<Car> onDeleteCar;
  final ValueChanged<Car> onToggleArchive;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Архив'),
      ),
      body: ArchivedCarsScreen(
        cars: cars,
        onCreateCar: onCreateCar,
        onViewCar: onViewCar,
        onEditCar: onEditCar,
        onDeleteCar: onDeleteCar,
        onToggleArchive: onToggleArchive,
      ),
    );
  }
}
