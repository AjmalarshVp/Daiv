part of 'jumble_bloc.dart';

sealed class JumbleEvent {}

final class GetJumbleWordsLevelsEvent extends JumbleEvent{}

final class GetJumbleGameDataEvent extends JumbleEvent {}

final class CheckJumbleGameResultEvent extends JumbleEvent {
  final String level;
  final String languageCode;
  final List<Map<String, dynamic>> shlokaRows;

  CheckJumbleGameResultEvent({
    required this.level,
    required this.languageCode,
    required this.shlokaRows,
  });
}
