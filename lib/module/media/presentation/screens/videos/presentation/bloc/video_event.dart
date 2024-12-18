part of 'video_bloc.dart';

sealed class VideoEvent {
  const VideoEvent();
}

class GetCategoryVideo extends VideoEvent {
  GetCategoryVideo();
}
