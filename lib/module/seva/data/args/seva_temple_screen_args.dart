import 'package:daiv/module/seva/data/models/available_temple_item_model.dart';

class SevaTempleScreenArgs {
  final Content temple;
  final String itemType;
  final String itemId;

  SevaTempleScreenArgs({
    required this.temple,
    required this.itemType,
    required this.itemId,
  });
}
