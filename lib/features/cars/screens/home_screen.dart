import 'package:flutter/material.dart';

import '../models/car.dart';
import '../state/car_statistics.dart';
import 'active_cars_screen.dart';
import 'all_cars_screen.dart';
import 'archived_cars_screen.dart';
import 'car_detail_screen.dart';
import 'car_form_screen.dart';
import 'dashboard_screen.dart';
import 'service_cars_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.cars,
    required this.onCreateCar,
    required this.onUpdateCar,
    required this.onDeleteCar,
    required this.onToggleArchive,
  });

  static const routeName = '/horizontal';

  final List<Car> cars;
  final ValueChanged<Car> onCreateCar;
  final void Function(String id, Car updatedCar) onUpdateCar;
  final ValueChanged<String> onDeleteCar;
  final ValueChanged<String> onToggleArchive;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final stats = CarStatistics.fromCars(widget.cars);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Картотека автомобилей'),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          CarDashboardScreen(
            statistics: stats,
            onCreateCar: _openCreateForm,
            onViewCar: _openDetails,
            onEditCar: _openEditForm,
            onDeleteCar: _confirmDelete,
            onToggleArchive: _toggleArchiveFromDashboard,
          ),
          AllCarsScreen(
            cars: widget.cars,
            onCreateCar: _openCreateForm,
            onViewCar: _openDetails,
            onEditCar: _openEditForm,
            onDeleteCar: _confirmDelete,
            onToggleArchive: _toggleArchive,
          ),
          ActiveCarsScreen(
            cars: widget.cars,
            onCreateCar: _openCreateForm,
            onViewCar: _openDetails,
            onEditCar: _openEditForm,
            onDeleteCar: _confirmDelete,
            onToggleArchive: _toggleArchive,
          ),
          ServiceCarsScreen(
            cars: widget.cars,
            onCreateCar: _openCreateForm,
            onViewCar: _openDetails,
            onEditCar: _openEditForm,
            onDeleteCar: _confirmDelete,
            onToggleArchive: _toggleArchive,
          ),
          ArchivedCarsScreen(
            cars: widget.cars,
            onCreateCar: _openCreateForm,
            onViewCar: _openDetails,
            onEditCar: _openEditForm,
            onDeleteCar: _confirmDelete,
            onToggleArchive: _toggleArchive,
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Сводка',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_alt_outlined),
            selectedIcon: Icon(Icons.list_alt),
            label: 'Все',
          ),
          NavigationDestination(
            icon: Icon(Icons.directions_car_outlined),
            selectedIcon: Icon(Icons.directions_car),
            label: 'В эксплуатации',
          ),
          NavigationDestination(
            icon: Icon(Icons.handyman_outlined),
            selectedIcon: Icon(Icons.handyman),
            label: 'На сервисе',
          ),
          NavigationDestination(
            icon: Icon(Icons.archive_outlined),
            selectedIcon: Icon(Icons.archive),
            label: 'Архив',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openCreateForm,
        icon: const Icon(Icons.add),
        label: const Text('Добавить авто'),
      ),
    );
  }

  Future<void> _openCreateForm() async {
    final newCar = await Navigator.of(context).push<Car>(
      MaterialPageRoute(
        builder: (_) => const CarFormScreen(),
      ),
    );
    if (newCar != null) {
      widget.onCreateCar(newCar);
    }
  }

  Future<void> _openEditForm(Car car) async {
    final updatedCar = await Navigator.of(context).push<Car>(
      MaterialPageRoute(
        builder: (_) => CarFormScreen(car: car),
      ),
    );
    if (updatedCar != null) {
      widget.onUpdateCar(car.id, updatedCar);
    }
  }

  Future<void> _openDetails(Car car) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => CarDetailScreen(
          car: car,
          onEditCar: (value) {
            Navigator.of(context).pop();
            _openEditForm(value);
          },
          onDeleteCar: (value) {
            Navigator.of(context).pop();
            _confirmDelete(value);
          },
          onToggleArchive: (value) {
            Navigator.of(context).pop();
            _toggleArchive(value);
          },
        ),
      ),
    );
  }

  Future<void> _confirmDelete(Car car) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Удаление карточки'),
        content: Text(
          'Удалить автомобиль ${car.displayName} (${car.vin}) из картотеки?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Удалить'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      widget.onDeleteCar(car.id);
    }
  }

  void _toggleArchive(Car car) {
    widget.onToggleArchive(car.id);
  }

  void _toggleArchiveFromDashboard(Car car) {
    widget.onToggleArchive(car.id);
    setState(() {});
  }
}
