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

class GetReels extends ReelEvent {}
