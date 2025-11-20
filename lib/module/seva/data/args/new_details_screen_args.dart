import 'package:daiv/module/seva/data/models/available_temple_item_model.dart';
import 'package:daiv/module/seva/data/models/temple_with_sevas_model.dart';

class NewDetailsScreenArgs {
  final Content temple;
  final String itemType;
  final String itemId;
  final double totalAmount;
  final DateTime? selectedDate;
  final List<Seva>? selectedSevas;
  final OrderType? orderType;
  final int? quantity;
  final String? prasadhamName;

  NewDetailsScreenArgs({
    required this.temple,
    required this.itemType,
    required this.itemId,
    required this.totalAmount,
    this.selectedDate,
    this.selectedSevas,
    this.orderType = OrderType.seva,
    this.quantity,
    this.prasadhamName,
  });
}

enum OrderType {
  seva,
  prasadham,
  donation,
}
