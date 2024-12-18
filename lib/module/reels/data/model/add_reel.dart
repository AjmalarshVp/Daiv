import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

class AddReelModel {
  final String description;
  final XFile reelsVideo;
  final String duration;

  AddReelModel({
    required this.description,
    required this.reelsVideo,
    required this.duration,
  });

  Future<FormData> toFormData() async {
    return FormData.fromMap({
      'description': description,
      'reelsVideo': await MultipartFile.fromFile(
        reelsVideo.path,
        contentType: DioMediaType('video', 'mp4'),
        filename: reelsVideo.name,
      ),
      'duration': duration,
    });
  }
}
