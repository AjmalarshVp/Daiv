part of 'reel_bloc.dart';

sealed class ReelState extends Equatable {
  @override
  List<Object> get props => [];
}

class EmptyState extends ReelState {}

class Uploading extends ReelState {}

class ReelAdded extends ReelState {}

class Reels extends ReelState {
  Reels({required this.data});
  final ReelsModel data;

  @override
  List<Object> get props => [data.content.length];
}

class Error extends ReelState {
  Error({required this.errorMessage});
  final String errorMessage;
}
