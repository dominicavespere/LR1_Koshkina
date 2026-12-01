import 'package:test/test.dart';
import 'package:lr1_ar_models/ar_models.dart';
import 'package:lr1_ar_models/services.dart';

void main() {
  final models = <ArModel>[
    ArModel(id: 1, name: 'Robot', description: 'Учебная модель промышленного робота', modelPath: 'assets/models/robot.glb', category: 'Робототехника'),
    ArModel(id: 4, name: 'Engine', description: 'Двигатель внутреннего сгорания', modelPath: 'assets/models/engine.glb', category: 'Механика'),
  ];

  group('Поиск по ID (findModelById)', () {
    test('Существующая модель', () {
      expect(findModelById(models, 1)?.name, 'Robot');
    });
    test('Несуществующая модель', () {
      expect(findModelById(models, 999), isNull);
    });
  });

  group('Поиск по QR (findModelByQr)', () {
    test('Тест 1: Существующая модель "1"', () {
      expect(findModelByQr(models, '1')?.name, 'Robot');
    });
    test('Тест 2: Другая существующая модель "4"', () {
      expect(findModelByQr(models, '4')?.name, 'Engine');
    });
    test('Тест 3: Несуществующий ID "999"', () {
      expect(findModelByQr(models, '999'), isNull);
    });
    test('Тест 4: Некорректная строка "abc"', () {
      expect(findModelByQr(models, 'abc'), isNull);
    });
    test('Тест 5: Отрицательный ID "-5"', () {
      expect(findModelByQr(models, '-5'), isNull);
    });
    test('Тест 6: Пустая строка ""', () {
      expect(findModelByQr(models, ''), isNull);
    });
    test('Тест 7: Нулевой ID "0"', () {
      expect(findModelByQr(models, '0'), isNull);
    });
  });
}
