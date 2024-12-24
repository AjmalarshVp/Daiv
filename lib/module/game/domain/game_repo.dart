import 'package:daiv/module/game/model/try_luck_model.dart';

abstract class GameRepo {
  Future<List<Lucks>> getYourLucks();
  Future<bool> postYourLucks(int id);
}
