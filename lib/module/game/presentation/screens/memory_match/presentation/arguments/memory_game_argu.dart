import 'package:daiv/module/game/presentation/screens/memory_match/model/memory_game_model.dart';

class MemoryGameArgument {
  List<AllGameImage> image;
  int id;
  int? nextId;
  int currentLevel;
  MemoryGameArgument({
    required this.image,
    required this.id,
    required this.currentLevel,
    this.nextId,
  });
}
