part of 'review_bloc.dart';

sealed class ReviewState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialState extends ReviewState {}

class Reviews extends ReviewState {
  final ReviewModel data;

  Reviews({required this.data});
}

class ReviewError extends ReviewState {
  final String errorMessage;

  ReviewError({required this.errorMessage});
}
