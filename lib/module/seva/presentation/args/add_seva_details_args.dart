import 'package:daiv/module/seva/data/explore_temple_data_with_all_item_model.dart';

import '../widgets/new_details_widget.dart';

class SevaAddDetailsArgs {
  final int id;
  final String timeSlot;
  final String date;
  final Donation seva;

  SevaAddDetailsArgs(
      {required this.id,
      required this.seva,
      required this.date,
      required this.timeSlot});
}

class SevaAddDetailsArgsAddress {
  final int id;
  final String timeSlot;
  final String date;
  final Donation seva;
  final List<CheckOutAddressModel> addresses;

  SevaAddDetailsArgsAddress(
      {required this.id,
      required this.seva,
      required this.date,
      required this.timeSlot,
      required this.addresses});
}
