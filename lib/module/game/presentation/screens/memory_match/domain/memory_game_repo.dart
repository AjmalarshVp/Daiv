import 'package:daiv/module/game/presentation/screens/memory_match/model/memory_game_model.dart';

abstract class MemoryGameRepo {
  Future<List<GameLevels>> getAllGameLevel();
  Future<List<GameLevels>> getGameByID(String id);
  postGameCompletion(String id, int sec);
}
