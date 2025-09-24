part of 'home_clip_bloc.dart';

@immutable
sealed class HomeClipState {}

final class HomeClipInitial extends HomeClipState {}

final class GetHomeScreenReelsState extends HomeClipState {
  final List<HomeScreeReelData> data;

  GetHomeScreenReelsState({required this.data});
}

final class GetHomeScreenReelsError extends HomeClipState {}
final class ReelInteractionState extends HomeClipState {
  final bool isSuccess;

  ReelInteractionState(this.isSuccess);
}

final class ReelsLoadingState extends HomeClipState{

}