import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_game_levels_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_result_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_word_game_model.dart';

abstract interface class IJumbleGameRepository {
  Future<JumbleWordGameModel> getJumbleGame();
  Future<JumbleGameResultModel> getJumbleGameResult({
    required String level,
    required String languageCode,
    required List<Map<String, dynamic>> shlokaRows,
  });
  Future<JumbleGameLevelsModel> getJumbleWordsLevels();
}
