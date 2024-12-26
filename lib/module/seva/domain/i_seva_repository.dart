import 'package:daiv/module/seva/data/seva_model.dart';

abstract interface class ISevaRepository {
  Future<SevaModel> getItemsByType({required String itemType});
}
