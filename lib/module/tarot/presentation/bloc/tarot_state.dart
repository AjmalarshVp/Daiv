part of 'tarot_bloc.dart';

sealed class TarotState{}

final class TarotInitialState extends TarotState{}

final class TarotLoadingState extends TarotState{}

final class TarotFetchState extends TarotState{
  final TarotModel tarot;

  TarotFetchState(this.tarot);
}

final class TarotErrorState extends TarotState{
  final String error;

  TarotErrorState(this.error);
}

final class CloseButtonClickState extends TarotState{}