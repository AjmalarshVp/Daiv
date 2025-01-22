part of 'game_bloc.dart';

sealed class GameEvent {
  const GameEvent();
}

class GetAllLuckPoints extends GameEvent {
  GetAllLuckPoints();
}

class PostLuckPoints extends GameEvent {
  final int id;
  PostLuckPoints({required this.id});
}
