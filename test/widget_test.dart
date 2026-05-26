import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab5_base/main.dart';

void main() {
  testWidgets('Успішне обчислення квадрата', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: CalcScreen()));
    await tester.pumpAndSettle();

    final numberField = find.byType(TextField);
    final calcButton = find.byType(ElevatedButton);

    await tester.enterText(numberField, '6');
    await tester.tap(calcButton);
    await tester.pump();

    expect(find.text('Квадрат числа: 36.0'), findsOneWidget);
  });

  testWidgets('Помилка при введенні тексту', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: CalcScreen()));
    await tester.pumpAndSettle();

    final numberField = find.byType(TextField);
    final calcButton = find.byType(ElevatedButton);

    await tester.enterText(numberField, 'текст');
    await tester.tap(calcButton);
    await tester.pump();

    expect(find.text('Помилка: Введіть коректне число'), findsOneWidget);
  });
}
