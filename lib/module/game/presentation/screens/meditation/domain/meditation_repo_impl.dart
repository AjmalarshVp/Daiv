import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/game/presentation/screens/meditation/domain/meditation_repo.dart';
import 'package:daiv/module/game/presentation/screens/meditation/model/meditation_level_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

class MeditationRepoImpl extends MeditationRepo {
  final NetworkService _service = NetworkService();
  @override
  Future<MeditationModel> getAllLevels() async {
    try {
      NetworkResponseModel model = await _service.get(
        endpoint: ApiEndPoints.getMeditationLevels,
      );

      if (model.error) {
        throw model;
      }
      MeditationModel data = MeditationModel.fromJson(model.body);
      return data;
    } catch (e) {
      throw Exception("Failed to fetch meditation levels: ${e.toString()}");
    }
  }

  @override
  Future<bool> postLevelCompleted(int level) async {
    try {
      NetworkResponseModel model = await _service.post(
          endpoint: ApiEndPoints.meditationLevelCompleted,
          data: {"level": level});

      if (model.error) {
        throw model;
      }

      return true;
    } catch (e) {
      return false;
    }
  }
}
