part of 'tarot_bloc.dart';

sealed class TarotEvent {}

final class GetTarotEvent extends TarotEvent {
  final String date;
  final bool isText;

  GetTarotEvent({required this.date, this.isText = false});
}

final class CloseButtonClick extends TarotEvent {}
