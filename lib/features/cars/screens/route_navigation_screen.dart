import 'package:flutter/material.dart';

import 'vertical_navigation/vertical_car_pages.dart';

class RouteNavigationScreen extends StatelessWidget {
  const RouteNavigationScreen({super.key});

  static const routeName = '/vertical';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Вертикальная навигация'),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.dashboard_customize_outlined),
            title: const Text('Сводная статистика'),
            subtitle: const Text('Страница с общими показателями автопарка'),
            onTap: () {
              Navigator.pushNamed(
                context,
                VerticalDashboardScreen.routeName,
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.directions_car_filled_outlined),
            title: const Text('Все автомобили'),
            onTap: () {
              Navigator.pushNamed(
                context,
                VerticalAllCarsScreen.routeName,
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.check_circle_outline),
            title: const Text('В эксплуатации'),
            onTap: () {
              Navigator.pushNamed(
                context,
                VerticalActiveCarsScreen.routeName,
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.build_circle_outlined),
            title: const Text('На сервисе'),
            onTap: () {
              Navigator.pushNamed(
                context,
                VerticalServiceCarsScreen.routeName,
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.archive_outlined),
            title: const Text('Архив'),
            onTap: () {
              Navigator.pushNamed(
                context,
                VerticalArchivedCarsScreen.routeName,
              );
            },
          ),
        ],
      ),
    );
  }
}
