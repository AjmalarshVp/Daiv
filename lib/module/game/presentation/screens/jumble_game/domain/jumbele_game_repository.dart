import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';
import 'package:daiv/utils/constants/enums.dart';

import 'i_jumbele_game_repository.dart';

final class IJumbleGameRepositoryImpl implements IJumbleGameRepository {
  final networkService = NetworkService();
  final SecureStorage prefs = SecureStorage();

  @override
  Future<JumbleGame> getJumbleGame() async {
    String lang =
        await prefs.read(key: SecureStorageEnum.placeSelected.name) ?? 'en_US';
    final response = await networkService
        .get(endpoint: ApiEndPoints.getJumbleGame, queryParameters: {
      'languageCode': lang,
    });
    if (response.error) {
      return JumbleGame();
    }
    JumbleGame jumbleGame = JumbleGame.fromJson(response.body);
    // List<Memes>? thoughtsList = memesModel.content;
    return jumbleGame;
  }

  @override
  Future<String> updateLevel() async {
    String lang =
        await prefs.read(key: SecureStorageEnum.placeSelected.name) ?? 'en_US';
    final response = await networkService
        .get(endpoint: ApiEndPoints.getJumbleGame, queryParameters: {
      'languageCode': lang,
    });
    if (response.error) {
      return "";
    }
    JumbleGame jumbleGame = JumbleGame.fromJson(response.body);
    // List<Memes>? thoughtsList = memesModel.content;
    return "";
  }
}
