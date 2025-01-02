import 'package:daiv/module/game/domain/game_repo.dart';
import 'package:daiv/module/game/model/try_luck_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'game_event.dart';
part 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  late GameRepo repository;
  GameBloc(this.repository) : super(GameInitial()) {
    on<GetAllLuckPoints>(_getAllLuckPoints);
    on<PostLuckPoints>(_postLuckPoints);
  }
  _getAllLuckPoints(GetAllLuckPoints event, Emitter<GameState> emit) async {
    final List<TryLock> result = await repository.getYourLucks();
    emit(ShowLuckState(data: result));
  }

  _postLuckPoints(PostLuckPoints event, Emitter<GameState> emit) async {
    bool result = await repository.postYourLucks(event.id);
  }
}
