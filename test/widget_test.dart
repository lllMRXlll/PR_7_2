import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pr5auto/features/cars/state/car_controller.dart';
import 'package:pr5auto/main.dart';

void main() {
  testWidgets('Opens form from dashboard', (tester) async {
    await tester.pumpWidget(
      CarCatalogApp(seedCars: CarController.sampleCars()),
    );

    expect(find.text('Выбор навигации'), findsOneWidget);

    await tester.tap(find.text('Горизонтальная (NavigationBar)'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Картотека автомобилей'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Новая карточка'), findsOneWidget);
    expect(find.text('Марка'), findsOneWidget);
  });
}
