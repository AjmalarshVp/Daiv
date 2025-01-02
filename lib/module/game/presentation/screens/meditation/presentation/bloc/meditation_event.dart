part of 'meditation_bloc.dart';

sealed class MeditationEvent {
  const MeditationEvent();
}

class GetMeditationLevel extends MeditationEvent {
  GetMeditationLevel();
}

class MeditationCompletedEvent extends MeditationEvent {
  int id;
  MeditationCompletedEvent({required this.id});
}
