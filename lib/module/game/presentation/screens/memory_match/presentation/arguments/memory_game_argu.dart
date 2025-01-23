import 'package:daiv/common_import.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/model/memory_game_model.dart';

class MemoryGameArgument {
  List<AllGameImage> image;
  int id;
  int? nextId;
  int currentLevel;
  final BuildContext context;
  final List<GameLevels> allLevels;

  MemoryGameArgument({
    required this.image,
    required this.context,
    required this.id,
    required this.currentLevel,
    this.nextId,
    required this.allLevels,
  });
}
