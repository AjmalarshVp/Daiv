import 'package:daiv/module/seva/data/models/available_temple_item_model.dart';

class DonationTempleScreenArgs {
  final Content temple;
  final String itemType;
  final String itemId;

  DonationTempleScreenArgs({
    required this.temple,
    required this.itemType,
    required this.itemId,
  });
}
