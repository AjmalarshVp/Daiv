import 'package:daiv/module/quiz/domain/quiz_repo.dart';
import 'package:daiv/module/quiz/model/get_quiz_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'quiz_event.dart';
part 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  late QuizRepo repository;
  List<Questions> allQue = [];
  int index = 0;
  QuizBloc(this.repository) : super(QuizInitial()) {
    on<GetQuestionsEvent>(_getQuestionEvent);
    on<NextQuestionEvent>(_nextQuestionEvent);
  }

  _getQuestionEvent(GetQuestionsEvent event, Emitter<QuizState> emit) async {
    List<Questions> data = await repository.getQuestions();
    allQue.addAll(data);
    emit(
        QuestionsState(question: data.first, index: 0, totalQues: data.length));
  }

  _nextQuestionEvent(NextQuestionEvent event, Emitter<QuizState> emit) {
    index++;

    if (index < allQue.length) {
      emit(QuestionsState(
          question: allQue[index], index: index, totalQues: allQue.length));
    }
  }
}
