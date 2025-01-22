part of 'jumble_bloc.dart';

sealed class JumbleState {}

final class JumbleInitialState extends JumbleState {}

final class JumbleGameLoadingState extends JumbleState {}

final class JumbleGameLevelFetchedState extends JumbleState {
  final JumbleWordGameModel gameData;

  JumbleGameLevelFetchedState(this.gameData);
}

final class ErrorFetchingJumbleDataState extends JumbleState {
  final String error;

  ErrorFetchingJumbleDataState(this.error);
}

final class JumbleGameResultsCheckingState extends JumbleState {}

final class JumbleGameResultsFetchedState extends JumbleState {
  final JumbleGameResultModel results;

  JumbleGameResultsFetchedState(this.results);
}

final class ErrorCheckingJumbleResultsStates extends JumbleState {
  final String error;

  ErrorCheckingJumbleResultsStates(this.error);
}

final class JumbleWordsLevelsFetchedState extends JumbleState {
  final JumbleGameLevelsModel levels;

  JumbleWordsLevelsFetchedState(this.levels);
}

final class ErrorFetchingJumbleLevelsState extends JumbleState {
  final String error;

  ErrorFetchingJumbleLevelsState(this.error);
}
