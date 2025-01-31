import 'dart:math';

import 'package:daiv/module/game/presentation/screens/memory_match/domain/memory_game_repo.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/model/memory_game_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'memory_game_event.dart';
part 'memory_game_state.dart';

class MemoryGameBloc extends Bloc<MemoryGameEvent, MemoryGameState> {
  late MemoryGameRepo repository;

  MemoryGameBloc(this.repository) : super(MemoryGameInitial()) {
    on<GetMemoryGameEvent>(_getMemoryGameEvent);
    on<PostCompleteGameEvent>(_postCompleteGameEvent);
  }

  _getMemoryGameEvent(
      GetMemoryGameEvent event, Emitter<MemoryGameState> emit) async {
    List<GameLevels> images = await repository.getAllGameLevel();

    emit(MemoryGameStartState(allImage: images));
  }

  _postCompleteGameEvent(
      PostCompleteGameEvent event, Emitter<MemoryGameState> emit) async {
    await repository.postGameCompletion(event.id.toString(), event.duration);
  }
}

final memoryGameCoinMap = {
  1: 10,
  2: 20,
  3: 30,
  4: 40,
  5: 50,
};
final memoryGamePlayDurationMap = {
  1: 30,
  2: 60,
  3: 90,
  4: 120,
  5: 150,
};
