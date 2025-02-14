import 'package:daiv/module/quiz/domain/quiz_repo.dart';
import 'package:daiv/module/quiz/model/get_quiz_model.dart';
import 'package:daiv/module/quiz/model/post_answer.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'quiz_event.dart';
part 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  late QuizRepo repository;
  List<Questions> allQue = [];
  List<Answer> answerModel = [];
  int index = 0;
  int correctAns = 0;

  QuizBloc(this.repository) : super(QuizInitial()) {
    on<GetQuestionsEvent>(_getQuestionEvent);
    on<NextQuestionEvent>(_nextQuestionEvent);
    on<RequestAnswerPostEvent>(_requestAnswerPostEvent);
  }

  _getQuestionEvent(GetQuestionsEvent event, Emitter<QuizState> emit) async {
    List<Questions> data = await repository.getQuestions();
    if (data.isEmpty) {
      emit(NoQuizForToday());
    } else {
      allQue.clear();
      allQue.addAll(data);
      emit(
        QuestionsState(
          question: data.first,
          index: 0,
          totalQues: data.length,
        ),
      );
    }
  }

  _nextQuestionEvent(NextQuestionEvent event, Emitter<QuizState> emit) {
    if (event.continuePost) {
      answerModel.clear();
      answerModel.add(Answer(questionId: event.queId, answer: event.ans));
      if (allQue[index].answer == event.ans) {
        correctAns++;
      }
    }

    index++;
    if (index < allQue.length) {
      emit(QuestionsState(
          question: allQue[index], index: index, totalQues: allQue.length));
    } else {
      //result logics----------
      emit(ResultState(
        correctAnswer: correctAns,
        totalQuestion: allQue.length,
        currQuestionIdx: index,
      ));
    }
    if (event.continuePost) {
      add(RequestAnswerPostEvent());
    }
  }

  _requestAnswerPostEvent(
      RequestAnswerPostEvent event, Emitter<QuizState> emit) {
    PostAnswerModel model = PostAnswerModel(answers: answerModel);
    repository.postAnswer(model);
  }
}
