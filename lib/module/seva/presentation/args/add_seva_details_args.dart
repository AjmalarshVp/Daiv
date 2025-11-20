import 'package:daiv/module/seva/data/models/explore_temple_data_with_all_item_model.dart';
import 'package:daiv/module/seva/data/models/explore_temple_model.dart';
import 'package:daiv/module/seva/data/models/temple_with_sevas_model.dart';

import '../widgets/new_details_widget.dart';

class SevaAddDetailsArgs {
  final int id;
  final String timeSlot;
  final String date;
  final Donation seva;
  final SevaContent sevaContent;

  SevaAddDetailsArgs({
    required this.id,
    required this.seva,
    required this.date,
    required this.timeSlot,
    required this.sevaContent,
  });
}

class SevaAddDetailsArgsAddress {
  final int id;
  final String timeSlot;
  final String date;
  final Donation seva;
  final List<CheckOutAddressModel> addresses;
  final SevaContent sevaContent;
  final String phoneNumber;

  SevaAddDetailsArgsAddress(
      {required this.id,
      required this.seva,
      required this.date,
      required this.timeSlot,
      required this.addresses,
      required this.sevaContent,
      required this.phoneNumber});
}
