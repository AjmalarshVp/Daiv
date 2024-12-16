part of 'quiz_bloc.dart';

sealed class QuizEvent {
  const QuizEvent();
}

class GetQuestionsEvent extends QuizEvent {
  GetQuestionsEvent();
}

class NextQuestionEvent extends QuizEvent {
  NextQuestionEvent();
}
