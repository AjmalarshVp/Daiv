// import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';
// import 'package:daiv/module/seva/presentation/widgets/new_details_widget.dart';
// import '../../community_screen/data/community_temple_model.dart';
import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';

import '../presentation/widgets/new_details_widget.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart' ;

class DetailsScreenArgs {
  final String itemType;
  final String itemId;
  final int totalAmount;
  final DateTime? selectedDate;
  final String selectedDay;
  final String selectedSlot;
  final List<Seva> sevas;
  final List<CheckOutAddressModel> addresses;
  final SevaContent temple;

  DetailsScreenArgs({
    required this.itemType,
    required this.itemId,
    required this.totalAmount,
    this.selectedDate,
    required this.selectedDay,
    required this.selectedSlot,
    required this.sevas,
    required this.addresses,
    required this.temple,
  });
}
