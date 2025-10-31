import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'route_navigation_screen.dart';

class NavigationSelectorScreen extends StatelessWidget {
  const NavigationSelectorScreen({super.key});

  static const routeName = '/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Выбор навигации'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Выберите тип навигации',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {
                Navigator.of(context)
                    .pushReplacementNamed(HomeScreen.routeName);
              },
              icon: const Icon(Icons.view_carousel_outlined),
              label: const Text('Горизонтальная (NavigationBar)'),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.of(context)
                    .pushReplacementNamed(RouteNavigationScreen.routeName);
              },
              icon: const Icon(Icons.vertical_align_center_outlined),
              label: const Text('Вертикальная (маршруты)'),
            ),
          ],
        ),
      ),
    );
  }
}
