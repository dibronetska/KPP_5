import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:individual_task/main.dart'; // перевір назву свого проекту

void main() {
  testWidgets('Тест зміни статусу запису', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: BeautyServiceScreen()));

    // 1. Початковий стан: текст про вільні місця та іконка календаря
    expect(find.text('Манікюр: є вільні місця'), findsOneWidget);
    expect(find.byIcon(Icons.calendar_today), findsOneWidget);

    // 2. Натискаємо кнопку запису
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle(); // pumpAndSettle бо у нас є анімація кольору

    // 3. Стан після натискання: новий текст та іконка підтвердження
    expect(find.text('Ви записані на візит!'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.text('Скасувати запис'), findsOneWidget);
  });
}