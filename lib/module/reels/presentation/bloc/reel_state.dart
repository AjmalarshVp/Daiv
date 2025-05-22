part of 'reel_bloc.dart';

sealed class ReelState extends Equatable {
  @override
  List<Object> get props => [];
}

class EmptyState extends ReelState {}

class Uploading extends ReelState {}

class ReelAdded extends ReelState {}

class MyReels extends ReelState {
  MyReels({required this.data});

  final MyReelsModel data;

  @override
  List<Object> get props => [data.content.length];
}

class Reels extends ReelState {
  Reels({required this.data});

  final ReelsModel data;
}

class Error extends ReelState {
  Error({required this.errorMessage});

  final String errorMessage;
}

class FollowState extends ReelState {
  final bool res;
  final bool isPopUp;

  FollowState({required this.res, required this.isPopUp});

  @override
  List<Object> get props => [Random().nextDouble()];
}

final class ReelInteractionState extends ReelState {
  final bool isSuccess;

  ReelInteractionState(this.isSuccess);
}

final class ReelsLoadingState extends ReelState{

}
final class OtherUserReelsFetchedState extends ReelState{
  OtherProfileReelsModel reels;
  OtherUserReelsFetchedState(this.reels);
}
