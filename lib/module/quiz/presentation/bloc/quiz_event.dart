part of 'quiz_bloc.dart';

sealed class QuizEvent {
  const QuizEvent();
}

class GetQuestionsEvent extends QuizEvent {
  GetQuestionsEvent();
}

class NextQuestionEvent extends QuizEvent {
  final int queId;
  final String ans;
  final bool continuePost;
  NextQuestionEvent({
    required this.ans,
    required this.queId,
    this.continuePost = true,
  });
}

class RequestAnswerPostEvent extends QuizEvent {
  RequestAnswerPostEvent();
}
