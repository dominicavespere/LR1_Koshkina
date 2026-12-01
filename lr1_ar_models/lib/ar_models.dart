//Шаг 5
class ArModel {
  final int id;
  final String name;
  final String description;
  final String modelPath;
  final String category;

  // Шаг 6
  ArModel({
    required this.id,
    required this.name,
    required this.description,
    required this.modelPath,
    required this.category,
  });

  //Шаг 7
  @override
  String toString() {
    return 'ID: $id\nНазвание: $name\nОписание: $description\nФайл: $modelPath\nКатегория: $category';
  }
}
