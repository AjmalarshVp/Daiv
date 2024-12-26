import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/game/domain/game_repo.dart';
import 'package:daiv/module/game/model/try_luck_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

class GameRepoImpl extends GameRepo {
  final NetworkService _service = NetworkService();
  @override
  Future<List<TryLock>> getYourLucks() async {
    try {
      NetworkResponseModel model = await _service.get(
        endpoint: ApiEndPoints.getTryLuck,
      );

      if (model.error) {
        throw model;
      }
      print('|-------------------------------------------------------|');
      print('|-------------            1           ------------------|');
      print('|-------------------------------------------------------|');
      TryLuckModel data = TryLuckModel.fromJson(model.body);
      print('|-------------------------------------------------------|');
      print('|-------------            2           ------------------|');
      print('|-------------------------------------------------------|');
      return data.tryLocks;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<bool> postYourLucks(int id) async {
    try {
      NetworkResponseModel model = await _service
          .post(endpoint: ApiEndPoints.postLuck, queryParameters: {
        'selectedTryLockId': id,
      });

      if (model.error) {
        throw model;
      }
      return true;
    } catch (e) {
      return false;
    }
  }
}
