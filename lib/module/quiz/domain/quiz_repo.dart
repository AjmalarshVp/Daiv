import 'package:daiv/module/quiz/model/get_quiz_model.dart';

abstract class QuizRepo {
  Future<List<Questions>> getQuestions();
}
