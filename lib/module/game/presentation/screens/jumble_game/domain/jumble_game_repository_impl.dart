import 'package:daiv/core/network/network_service.dart';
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
}
