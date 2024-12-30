import 'package:daiv/module/seva/data/available_temple_item_model.dart';
import 'package:daiv/module/seva/data/seva_model.dart';
import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';

abstract interface class ISevaRepository {
  Future<SevaModel> getItemsByType({required String itemType});
  Future<AvailableTypeTempleModel> getTemplesByItemId({
    required String itemId,
    required String itemType,
  });
  Future<TempleWithSevasModel> getTempleSevasByTempleId({
    required String templeId,
    required String item,
  });
}
