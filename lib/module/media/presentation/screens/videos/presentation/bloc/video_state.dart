part of 'video_bloc.dart';

sealed class VideoState extends Equatable {
  @override
  List<Object> get props => [];
}

class VideoInitial extends VideoState {}

class CategoryVideo extends VideoState {}
