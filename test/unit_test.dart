import 'package:flutter_test/flutter_test.dart';

// Допоміжна функція для тестування логіки без UI
String calculateSquare(String input) {
  final number = double.tryParse(input);
  if (number == null) return 'Помилка';
  return (number * number).toString();
}

void main() {
  test('Коректне обчислення квадрата цілого числа', () {
    expect(calculateSquare('4'), '16.0');
    expect(calculateSquare('-5'), '25.0');
  });

  test('Коректне обчислення квадрата дробового числа', () {
    expect(calculateSquare('2.5'), '6.25');
  });

  test('Обробка некоректного введення (текст замість числа)', () {
    expect(calculateSquare('abc'), 'Помилка');
    expect(calculateSquare(''), 'Помилка');
  });
}
