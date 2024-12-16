import 'package:daiv/module/quiz/model/get_quiz_model.dart';
import 'package:daiv/module/quiz/model/post_answer.dart';

abstract class QuizRepo {
  Future<List<Questions>> getQuestions();

  Future<bool> postAnswer(PostAnswerModel model);
}
