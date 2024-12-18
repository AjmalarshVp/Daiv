import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/presentation/bloc/jumble_game_bloc.dart';

abstract interface class IJumbleGameRepository {
  Future<JumbleGame> getJumbleGame();
  Future<String> updateLevel();
}
