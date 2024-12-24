import 'package:daiv/module/game/presentation/screens/memory_match/model/memory_game_model.dart';

class MemoryGameArgument {
  List<AllGameImage> image;
  int id;
  int? nextId;
  MemoryGameArgument({
    required this.image,
    required this.id,
    this.nextId,
  });
}
