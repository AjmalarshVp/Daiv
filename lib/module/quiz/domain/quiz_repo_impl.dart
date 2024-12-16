import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/language/domain/use_case.dart';
import 'package:daiv/module/quiz/domain/quiz_repo.dart';
import 'package:daiv/module/quiz/model/get_quiz_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

class QuizRepoImpl extends QuizRepo {
  final NetworkService _service = NetworkService();
  @override
  Future<List<Questions>> getQuestions() async {
    try {
      String lang = await LanguageUseCase().checkIfThereAnyLocale();
      NetworkResponseModel responseModel =
          await _service.get(endpoint: ApiEndPoints.getQuiz, queryParameters: {
        'languageCode': lang,
      });
      if (responseModel.error) {
        throw responseModel;
      }
      GetQuizModel quizModel = GetQuizModel.fromJson(
        responseModel.body,
      );
      return quizModel.content;
    } catch (e) {
      return [];
    }
  }
}
