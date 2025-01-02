import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/domain/memory_game_repo.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/model/memory_game_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

class MemoryGameRepoImpl extends MemoryGameRepo {
  final NetworkService _service = NetworkService();
  @override
  Future<List<GameLevels>> getAllGameLevel() async {
    try {
      NetworkResponseModel responseModel =
          await _service.get(endpoint: ApiEndPoints.getMemoryGameLevel);
      if (responseModel.error) {
        throw responseModel;
      }

      MemoryGameModel model = MemoryGameModel.fromJson(responseModel.body);

      return model.content;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<GameLevels>> getGameByID(String id) async {
    try {
      NetworkResponseModel responseModel =
          await _service.get(endpoint: ApiEndPoints.getGameByID(id));
      if (responseModel.error) {
        throw responseModel;
      }
      MemoryGameModel model = MemoryGameModel.fromJson(responseModel.body);
      return model.content;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<bool> postGameCompletion(String id, int sec) async {
    try {
      NetworkResponseModel responseModel = await _service
          .post(endpoint: ApiEndPoints.postGameCompleted(id), queryParameters: {
        'noOfPoints': 10,
        'timeDuration': sec,
      });
      if (responseModel.error) {
        throw responseModel;
      }
      return true;
    } catch (e) {
      return false;
    }
  }
}
