import 'package:flutter/material.dart';

import '../models/car.dart';
import '../widgets/car_tile.dart';
import '../../../shared/widgets/empty_state.dart';

class AllCarsScreen extends StatefulWidget {
  const AllCarsScreen({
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
  State<AllCarsScreen> createState() => _AllCarsScreenState();
}

class _AllCarsScreenState extends State<AllCarsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _query = _searchController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredCars = widget.cars.where((car) {
      if (_query.isEmpty) return true;
      final haystack = '   '.toLowerCase();
      return haystack.contains(_query);
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              labelText: 'Поиск по марке, модели, владельцу или VIN',
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      tooltip: 'Очистить',
                      onPressed: () => _searchController.clear(),
                      icon: const Icon(Icons.clear),
                    )
                  : null,
            ),
          ),
        ),
        Expanded(
          child: filteredCars.isEmpty
              ? EmptyState(
                  icon: Icons.directions_car_outlined,
                  title: 'Ничего не найдено',
                  message:
                      'Измените параметры поиска или добавьте новую карточку автомобиля.',
                  actionLabel: 'Добавить автомобиль',
                  onAction: widget.onCreateCar,
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                  itemCount: filteredCars.length,
                  itemBuilder: (context, index) {
                    final car = filteredCars[index];
                    return CarTile(
                      car: car,
                      onTap: () => widget.onViewCar(car),
                      onEdit: () => widget.onEditCar(car),
                      onDelete: () => widget.onDeleteCar(car),
                      onToggleArchive: () => widget.onToggleArchive(car),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
