part of 'reel_bloc.dart';

sealed class ReelEvent {
  const ReelEvent();
}

class AddReel extends ReelEvent {
  final String description;
  final XFile reelsVideo;
  final int duration;

  AddReel({
    required this.description,
    required this.reelsVideo,
    required this.duration,
  });
}

class GetMyReels extends ReelEvent {
  GetMyReels({this.isMyProfile = false});

  final bool isMyProfile;
}

class GetReels extends ReelEvent {}

class DeleteReel extends ReelEvent {
  DeleteReel({required this.id});

  final int id;
}

class FollowUnFollow extends ReelEvent {
  final int id;
  final bool isPopUp;

  FollowUnFollow({required this.id, required this.isPopUp});
}

final class InteractWithReelEvent extends ReelEvent {
  final int reelId;
  final bool isLiked;
  final bool isShared;

  InteractWithReelEvent({
    required this.reelId,
    this.isLiked = false,
    this.isShared = false,
  });
}

class GetOtherUserReelsEvent extends ReelEvent {
  final int userId;
  GetOtherUserReelsEvent({required this.userId});
}


