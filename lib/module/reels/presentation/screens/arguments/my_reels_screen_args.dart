import 'package:daiv/module/reels/data/model/reels.dart';

class MyReelsScreenArgs {
  const MyReelsScreenArgs({
    required this.pageNumber,
    required this.data,
  });

  final int pageNumber;
  final ReelsModel data;
}
