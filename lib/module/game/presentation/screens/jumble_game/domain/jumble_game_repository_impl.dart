import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_game_levels_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_result_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_word_game_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/domain/i_jumble_game_repository.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

final class JumbleGameRepositoryImpl implements IJumbleGameRepository {
  final _networkService = NetworkService();

  @override
  Future<JumbleWordGameModel> getJumbleGame() async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getJumbleWordsLevelsAndDetails,
      queryParameters: {
        'languageCode': 'en_US',
      },
    );
    return JumbleWordGameModel.fromJson(res.body);
  }

  @override
  Future<JumbleGameResultModel> getJumbleGameResult({
    required String level,
    required String languageCode,
    required List<Map<String, dynamic>> shlokaRows,
  }) async {
    final res = await _networkService.put(
      endpoint: ApiEndPoints.getJumbleWordsLevelsAndDetails,
      data: {
        "levelCompleted": level,
        "languageCode": "en_US",
        "shlokaRowsList": shlokaRows,
      },
    );
    return JumbleGameResultModel.fromJson(res.body);
  }

  @override
  Future<JumbleGameLevelsModel> getJumbleWordsLevels() async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getJumbleWordsLevels,
    );
    return JumbleGameLevelsModel.fromJson(res.body);
  }
}
