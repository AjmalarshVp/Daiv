part of 'spinner_bloc.dart';

@immutable
sealed class SpinnerEvent {}

class SpinnerStartEvent extends SpinnerEvent {
  final String value;

  SpinnerStartEvent({required this.value});
}
