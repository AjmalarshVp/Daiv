part of 'memory_game_bloc.dart';

sealed class MemoryGameState extends Equatable {
  @override
  List<Object> get props => [];
}

class MemoryGameInitial extends MemoryGameState {}

class MemoryGameStartState extends MemoryGameState {
  final List<GameLevels> allImage;

  MemoryGameStartState({required this.allImage});

  @override
  List<Object> get props => [Random().nextDouble()];
}
