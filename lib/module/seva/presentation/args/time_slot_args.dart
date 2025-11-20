import 'package:daiv/module/seva/data/models/explore_temple_data_with_all_item_model.dart';
import 'package:daiv/module/seva/data/models/explore_temple_model.dart';

class TimeSlotArgs {
  final Donation seva;
  final int sevaId;
  final SevaContent sevaContent;

  TimeSlotArgs({
    required this.sevaId,
    required this.seva,
    required this.sevaContent,
  });
}
