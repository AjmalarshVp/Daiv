part of 'meditation_bloc.dart';

sealed class MeditationState extends Equatable {
  @override
  List<Object> get props => [];
}

class MeditationInitial extends MeditationState {}

class ShowLevelState extends MeditationState {
  final MeditationModel data;
  ShowLevelState({required this.data});
  @override
  List<Object> get props => [data];
}
