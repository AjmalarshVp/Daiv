part of 'video_bloc.dart';

sealed class VideoState extends Equatable {
  @override
  List<Object> get props => [];
}

class VideoInitial extends VideoState {}

class AllCategoryState extends VideoState {
  final List<VideoCategoryModel> categoryModel;

  AllCategoryState({required this.categoryModel});

  @override
  List<Object> get props => [Random().nextDouble()];
}

class CategoryVideos extends VideoState {
  final List<VideoContent> model;

  CategoryVideos({required this.model});

  @override
  List<Object> get props => [Random().nextDouble()];
}

class TrendingVideosState extends VideoState {
  final List<VideoContent> model;

  TrendingVideosState({required this.model});

  @override
  List<Object> get props => [Random().nextDouble()];
}

class RecentVideosState extends VideoState {
  final List<RecentlyPlayedContent> model;

  RecentVideosState({required this.model});

  @override
  List<Object> get props => [Random().nextDouble()];
}

class FavState extends VideoState {
  final bool result;
  final int id;

  FavState({required this.result, required this.id});

  @override
  List<Object> get props => [Random().nextDouble()];
}
