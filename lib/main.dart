import 'package:car_utils/car_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'features/cars/models/car.dart';
import 'features/cars/screens/car_detail_screen.dart';
import 'features/cars/screens/car_form_screen.dart';
import 'features/cars/screens/home_screen.dart';
import 'features/cars/screens/navigation_selector_screen.dart';
import 'features/cars/screens/route_navigation_screen.dart';
import 'features/cars/screens/vertical_navigation/vertical_car_pages.dart';
import 'features/cars/state/car_controller.dart';
import 'features/cars/state/car_statistics.dart';
import 'features/cars/state/image_service.dart';
import 'shared/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final seedCars = CarController.sampleCars();
  final preloadUrls = <String>{
    ...defaultBrandImages(),
    ...seedCars.map((car) => car.imageUrl).whereType<String>(),
  };
  await ImageService.instance.preload(preloadUrls.toList());

  runApp(CarCatalogApp(seedCars: seedCars));
}

class CarCatalogApp extends StatefulWidget {
  const CarCatalogApp({super.key, required this.seedCars});

  final List<Car> seedCars;

  @override
  State<CarCatalogApp> createState() => _CarCatalogAppState();
}

class _CarCatalogAppState extends State<CarCatalogApp> {
  late final CarController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CarController(initialCars: widget.seedCars);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Картотека авто',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ru', 'RU'),
        Locale('en'),
      ],
      initialRoute: NavigationSelectorScreen.routeName,
      onGenerateRoute: _onGenerateRoute,
    );
  }

  Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case NavigationSelectorScreen.routeName:
        return MaterialPageRoute(
          builder: (_) => const NavigationSelectorScreen(),
          settings: settings,
        );
      case HomeScreen.routeName:
        return MaterialPageRoute(
          builder: (_) => HomeScreen(
            cars: _controller.allCars,
            onCreateCar: _handleCreateCar,
            onUpdateCar: _handleUpdateCar,
            onDeleteCar: _handleDeleteCar,
            onToggleArchive: _handleToggleArchive,
          ),
          settings: settings,
        );
      case RouteNavigationScreen.routeName:
        return MaterialPageRoute(
          builder: (_) => const RouteNavigationScreen(),
          settings: settings,
        );
      case VerticalDashboardScreen.routeName:
        return MaterialPageRoute(
          builder: (context) => VerticalDashboardScreen(
            statistics: CarStatistics.fromCars(_controller.allCars),
            onCreateCar: () => _openCreateCar(context),
            onViewCar: (car) => _openCarDetails(context, car),
            onEditCar: (car) => _openEditCar(context, car),
            onDeleteCar: (car) => _confirmDeleteCar(context, car),
            onToggleArchive: (car) => _handleToggleArchive(car.id),
          ),
          settings: settings,
        );
      case VerticalAllCarsScreen.routeName:
        return MaterialPageRoute(
          builder: (context) => VerticalAllCarsScreen(
            cars: _controller.allCars,
            onCreateCar: () => _openCreateCar(context),
            onViewCar: (car) => _openCarDetails(context, car),
            onEditCar: (car) => _openEditCar(context, car),
            onDeleteCar: (car) => _confirmDeleteCar(context, car),
            onToggleArchive: (car) => _handleToggleArchive(car.id),
          ),
          settings: settings,
        );
      case VerticalActiveCarsScreen.routeName:
        return MaterialPageRoute(
          builder: (context) => VerticalActiveCarsScreen(
            cars: _controller.allCars,
            onCreateCar: () => _openCreateCar(context),
            onViewCar: (car) => _openCarDetails(context, car),
            onEditCar: (car) => _openEditCar(context, car),
            onDeleteCar: (car) => _confirmDeleteCar(context, car),
            onToggleArchive: (car) => _handleToggleArchive(car.id),
          ),
          settings: settings,
        );
      case VerticalServiceCarsScreen.routeName:
        return MaterialPageRoute(
          builder: (context) => VerticalServiceCarsScreen(
            cars: _controller.allCars,
            onCreateCar: () => _openCreateCar(context),
            onViewCar: (car) => _openCarDetails(context, car),
            onEditCar: (car) => _openEditCar(context, car),
            onDeleteCar: (car) => _confirmDeleteCar(context, car),
            onToggleArchive: (car) => _handleToggleArchive(car.id),
          ),
          settings: settings,
        );
      case VerticalArchivedCarsScreen.routeName:
        return MaterialPageRoute(
          builder: (context) => VerticalArchivedCarsScreen(
            cars: _controller.allCars,
            onCreateCar: () => _openCreateCar(context),
            onViewCar: (car) => _openCarDetails(context, car),
            onEditCar: (car) => _openEditCar(context, car),
            onDeleteCar: (car) => _confirmDeleteCar(context, car),
            onToggleArchive: (car) => _handleToggleArchive(car.id),
          ),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const NavigationSelectorScreen(),
          settings: settings,
        );
    }
  }

  void _handleCreateCar(Car car) {
    final enriched = _ensureImage(car);
    setState(() {
      _controller.addCar(enriched);
    });
  }

  void _handleUpdateCar(String id, Car updatedCar) {
    final enriched = _ensureImage(updatedCar);
    setState(() {
      _controller.updateCar(id, enriched);
    });
  }

  void _handleDeleteCar(String id) {
    setState(() {
      _controller.removeCar(id);
    });
  }

  void _handleToggleArchive(String id) {
    setState(() {
      _controller.toggleArchive(id);
    });
  }

  Future<void> _openCreateCar(BuildContext context) async {
    final newCar = await Navigator.of(context).push<Car>(
      MaterialPageRoute(
        builder: (_) => const CarFormScreen(),
      ),
    );
    if (newCar != null) {
      _handleCreateCar(newCar);
    }
  }

  Future<void> _openEditCar(BuildContext context, Car car) async {
    final updatedCar = await Navigator.of(context).push<Car>(
      MaterialPageRoute(
        builder: (_) => CarFormScreen(car: car),
      ),
    );
    if (updatedCar != null) {
      _handleUpdateCar(car.id, updatedCar);
    }
  }

  Future<void> _openCarDetails(BuildContext context, Car car) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => CarDetailScreen(
          car: car,
          onEditCar: (value) {
            Navigator.of(context).pop();
            _openEditCar(context, value);
          },
          onDeleteCar: (value) {
            Navigator.of(context).pop();
            _confirmDeleteCar(context, value);
          },
          onToggleArchive: (value) {
            Navigator.of(context).pop();
            _handleToggleArchive(value.id);
          },
        ),
      ),
    );
  }

  Future<void> _confirmDeleteCar(BuildContext context, Car car) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Удаление карточки'),
        content: Text(
          'Удалить автомобиль ${car.displayName} (${car.vin}) из картотеки?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Удалить'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      _handleDeleteCar(car.id);
    }
  }

  Car _ensureImage(Car car) {
    final hasImage = car.imageUrl?.trim().isNotEmpty ?? false;
    if (hasImage) return car;

    final nextUrl = ImageService.instance.getNextImageUrl();
    if (nextUrl == null) {
      return car;
    }
    return car.copyWith(imageUrl: nextUrl);
  }
}
