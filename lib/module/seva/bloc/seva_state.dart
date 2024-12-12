part of 'seva_bloc.dart';

@immutable
sealed class SevaState {}

final class SevaInitial extends SevaState {}

final class ChangeButtonState extends SevaState {
  final bool isChange;

  ChangeButtonState({required this.isChange});
}

final class ProceedButtonState extends SevaState {
  final bool isChange;

  ProceedButtonState({required this.isChange});
}
