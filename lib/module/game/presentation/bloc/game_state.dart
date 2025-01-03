part of 'game_bloc.dart';

sealed class GameState extends Equatable {
  @override
  List<Object> get props => [];
}

class GameInitial extends GameState {}

class ShowLuckState extends GameState {
  final TryLuckModel data;
  ShowLuckState({required this.data});
}
