part of 'home_clip_bloc.dart';

@immutable
sealed class HomeClipEvent {}

class GetHomeScreenClip extends HomeClipEvent {}

final class InteractWithReelEvent extends HomeClipEvent {
  final int reelId;
  final bool isLiked;

  InteractWithReelEvent({
    required this.reelId,
    this.isLiked = false,
  });
}
