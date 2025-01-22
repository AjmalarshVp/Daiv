part of 'memory_game_bloc.dart';

sealed class MemoryGameEvent {
  const MemoryGameEvent();
}

class GetMemoryGameEvent extends MemoryGameEvent {
  GetMemoryGameEvent();
}

class PostCompleteGameEvent extends MemoryGameEvent {
  int id;
  int duration;
  PostCompleteGameEvent({
    required this.id,
    required this.duration,
  });
}
