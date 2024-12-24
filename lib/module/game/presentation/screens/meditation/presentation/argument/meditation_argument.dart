import 'package:daiv/module/game/presentation/screens/meditation/model/meditation_level_model.dart';

class MeditationArgument {
  final bool isCaseShown;
  final Meditation modelData;
  final int? nextId;
  MeditationArgument({
    required this.isCaseShown,
    required this.modelData,
    this.nextId,
  });
}
