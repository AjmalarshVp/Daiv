part of 'quiz_bloc.dart';

sealed class QuizState extends Equatable {
  @override
  List<Object> get props => [];
}

class QuizInitial extends QuizState {}

class QuestionsState extends QuizState {
  final Questions question;
  final int index;
  final int totalQues;
  QuestionsState({
    required this.question,
    required this.index,
    required this.totalQues,
  });
  @override
  List<Object> get props => [index];
}

class NoQuizForToday extends QuizState {
  NoQuizForToday();
}

class ResultState extends QuizState {
  final int correctAnswer;
  final int totalQuestion;
  final int currQuestionIdx;
  ResultState({
    required this.correctAnswer,
    required this.totalQuestion,
    required this.currQuestionIdx,
  });
}
