import 'package:lr1_ar_models/ar_models.dart';
import 'package:lr1_ar_models/services.dart';
import 'dart:io';

void main() {
  final models = <ArModel>[
    ArModel(
      id: 1,
      name: 'Robot',
      description: 'Учебная модель промышленного робота',
      modelPath: 'assets/models/robot.glb',
      category: 'Робототехника',
    ),
    ArModel(
      id: 2,
      name: 'Space Helmet',
      description: 'Шлем космонавта',
      modelPath: 'assets/models/helmet.glb',
      category: 'Космос',
    ),
    ArModel(
      id: 3,
      name: 'Satellite',
      description: 'Спутник на орбите',
      modelPath: 'assets/models/satellite.glb',
      category: 'Космос',
    ),
    ArModel(
      id: 4,
      name: 'Engine',
      description: 'Двигатель внутреннего сгорания',
      modelPath: 'assets/models/engine.glb',
      category: 'Механика',
    ),
    ArModel(
      id: 5,
      name: 'Planet',
      description: 'Макет планеты Земля',
      modelPath: 'assets/models/planet.glb',
      category: 'Астрономия',
    ),
  ];

  print('Доступные модели:');
  for (int i = 0; i < models.length; i++) {
    print('${models[i].id} — ${models[i].name}');
  }

  print('\n=== Выбор модели ===');
  print('Введите ID модели (от 1 до 5) или "exit" для выхода:');

  while (true) {
    stdout.write('> ');
    final input = stdin.readLineSync();

    if (input == null || input.toLowerCase() == 'exit') {
      print('Выход из программы.');
      break;
    }

    final model = findModelByQr(models, input);
    if (model != null) {
      print('\n$model\n');
    } else {
      print('Модель с таким ID не найдена. Попробуйте еще раз.\n');
    }
  }
}

