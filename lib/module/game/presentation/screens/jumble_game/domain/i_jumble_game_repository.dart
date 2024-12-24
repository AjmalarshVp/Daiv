import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_word_game_model.dart';

abstract interface class IJumbleGameRepository{
  Future<JumbleWordGameModel> getJumbleGame();
}