part of 'jumble_game_bloc.dart';

@immutable
sealed class JumbleGameState {}

final class JumbleGameInitial extends JumbleGameState {}

final class ShowLoadingIndicator extends JumbleGameState {}

final class HideLoadingIndicator extends JumbleGameState {}

final class GetJumbleWordsState extends JumbleGameState {
  final JumbleGame jumbleGame;

  GetJumbleWordsState({required this.jumbleGame});
}
