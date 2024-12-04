part of 'spinner_bloc.dart';

@immutable
sealed class SpinnerState {}

final class SpinnerInitial extends SpinnerState {}

final class SpinnerValueState extends SpinnerState {
  final String value;

  SpinnerValueState({required this.value});
}
