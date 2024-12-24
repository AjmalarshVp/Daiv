part of 'jumble_bloc.dart';

sealed class JumbleState {}

final class JumbleInitialState extends JumbleState {}

final class JumbleGameLoadingState extends JumbleState{}

final class JumbleGameLevelFetchedState extends JumbleState {
  final JumbleWordGameModel gameData;

  JumbleGameLevelFetchedState(this.gameData);
}

final class ErrorFetchingJumbleDataState extends JumbleState {
  final String error;

  ErrorFetchingJumbleDataState(this.error);
}
