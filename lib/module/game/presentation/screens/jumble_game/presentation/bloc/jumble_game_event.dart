part of 'jumble_game_bloc.dart';

@immutable
sealed class JumbleGameEvent {}

final class GetJumbleGame extends JumbleGameEvent {}

final class UpdateLevel extends JumbleGameEvent {
  final String jumbleWord;

  UpdateLevel({required this.jumbleWord});
}
