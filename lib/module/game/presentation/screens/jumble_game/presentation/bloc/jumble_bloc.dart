import 'dart:async';

import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_word_game_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/domain/i_jumble_game_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'jumble_event.dart';
part 'jumble_state.dart';

class JumbleBloc extends Bloc<JumbleEvent, JumbleState> {
  final IJumbleGameRepository _repository;
  JumbleBloc(this._repository) : super(JumbleInitialState()) {
    on<GetJumbleGameDataEvent>(_getJumbleGameDataEvent);
  }

  void _getJumbleGameDataEvent(
    GetJumbleGameDataEvent event,
    Emitter<JumbleState> emit,
  ) async {
    emit(JumbleGameLoadingState());
    try {
      final res = await _repository.getJumbleGame();
      return emit(JumbleGameLevelFetchedState(res));
    } catch (e) {
      return emit(ErrorFetchingJumbleDataState(e.toString()));
    }
  }
}
