import 'package:daiv/module/media/presentation/screens/videos/model/video_by_category_model.dart';

class CategoryVideoArgument {
  final String name;
  final List<VideoContent> model;
  CategoryVideoArgument({
    required this.model,
    required this.name,
  });
}
