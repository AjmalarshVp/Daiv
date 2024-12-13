part of 'seva_bloc.dart';

@immutable
sealed class SevaEvent {}

class ChangeButtonValue extends SevaEvent {
  final bool isChange;

  ChangeButtonValue({
    required this.isChange,
  });
}

class ProceedButton extends SevaEvent {
  final bool isChange;
  final String amount;

  ProceedButton({required this.isChange, required this.amount});
}
