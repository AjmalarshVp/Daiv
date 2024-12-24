import 'package:daiv/module/game/presentation/screens/meditation/model/meditation_level_model.dart';

abstract class MeditationRepo {
  Future<MeditationModel> getAllLevels();
  Future<bool> postLevelCompleted(int level);
}
