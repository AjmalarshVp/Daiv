part of 'video_bloc.dart';

sealed class VideoEvent {
  const VideoEvent();
}

class GetAllCategory extends VideoEvent {
  GetAllCategory();
}

class GetAllTrendingVideo extends VideoEvent {
  GetAllTrendingVideo();
}

class GetAllRecentVideo extends VideoEvent {
  GetAllRecentVideo();
}

class SetRecentVideo extends VideoEvent {
  final int id;
  SetRecentVideo({required this.id});
}

class GetCategoryVideo extends VideoEvent {
  final String id;
  GetCategoryVideo({required this.id});
}

class DoFavEvent extends VideoEvent {
  final String id;
  DoFavEvent({required this.id});
}
