import 'package:lr1_ar_models/ar_models.dart';

ArModel? findModelById(List<ArModel> models, int id) {
  for (var model in models) {
    if (model.id == id) {
      return model;
    }
  }
  return null;
}

ArModel? findModelByQr(List<ArModel> models, String qrValue) {
  final int? parsedId = int.tryParse(qrValue);
  if (parsedId == null || parsedId <= 0) {
    return null;
  }
  return findModelById(models, parsedId);
}
