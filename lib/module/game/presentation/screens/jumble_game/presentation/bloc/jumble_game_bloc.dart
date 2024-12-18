import 'package:bloc/bloc.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/domain/i_jumbele_game_repository.dart';
import 'package:meta/meta.dart';

part 'jumble_game_event.dart';

part 'jumble_game_state.dart';

class JumbleGameBloc extends Bloc<JumbleGameEvent, JumbleGameState> {
  final IJumbleGameRepository jumbleGameRepository;

  JumbleGameBloc(this.jumbleGameRepository) : super(JumbleGameInitial()) {
    on<GetJumbleGame>(getJumbleGame);
    on<UpdateLevel>(updateJumbleGame);
  }

  Future<void> getJumbleGame(GetJumbleGame event, emit) async {
    emit(ShowLoadingIndicator());
    try {
      JumbleGame? response = await jumbleGameRepository.getJumbleGame();
      if (response.title!.isNotEmpty) {
        emit(HideLoadingIndicator());
        return emit(GetJumbleWordsState(jumbleGame: response));
      } else {}
    } catch (e) {
      emit(HideLoadingIndicator());
    }
  }

  Future<void> updateJumbleGame(UpdateLevel event, emit) async {
    emit(ShowLoadingIndicator());
    try {
      JumbleGame? response = await jumbleGameRepository.getJumbleGame();
      if (response.title!.isNotEmpty) {
        emit(HideLoadingIndicator());
        return emit(GetJumbleWordsState(jumbleGame: response));
      } else {
        emit(HideLoadingIndicator());
      }
    } catch (e) {
      print(e.toString());
      emit(HideLoadingIndicator());
    }
  }
}
