import 'package:daiv/module/seva/data/available_temple_item_model.dart';
import 'package:daiv/module/seva/data/seva_model.dart' as seva;
import 'package:daiv/module/seva/data/temple_with_prasadhams_model.dart';
import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';
import 'package:daiv/module/seva/presentation/widgets/new_details_widget.dart';

abstract interface class ISevaRepository {
  Future<seva.SevaModel> getItemsByType({required String itemType});
  Future<AvailableTypeTempleModel> getTemplesByItemId({
    required String itemId,
    required String itemType,
  });

  Future<TempleWithSevasModel> getTempleSevasByTempleId({
    required String templeId,
    required String item,
  });

  Future<TempleWithPrasadhamsModel> getTemplePrasadhamsByTempleId({
    required String templeId,
    required String item,
  });

  Future<bool> orderSeva({
    required String sevaId,
    required List<CheckOutAddressModel> participants,
    required String name,
    required String addressLine1,
    required String country,
    required String sevaDate,
    required String countryCode,
    required String phoneNumber,
  });
}
