import 'package:daiv/module/game/presentation/screens/meditation/domain/meditation_repo.dart';
import 'package:daiv/module/game/presentation/screens/meditation/model/meditation_level_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'meditation_event.dart';
part 'meditation_state.dart';

class MeditationBloc extends Bloc<MeditationEvent, MeditationState> {
  late MeditationRepo repository;
  MeditationBloc(this.repository) : super(MeditationInitial()) {
    on<GetMeditationLevel>(_getMeditationLevel);
    on<MeditationCompletedEvent>(_meditationCompletedEvent);
  }

  _getMeditationLevel(
      GetMeditationLevel event, Emitter<MeditationState> emit) async {
    final MeditationModel data = await repository.getAllLevels();
    emit(ShowLevelState(data: data));
  }

  _meditationCompletedEvent(
      MeditationCompletedEvent event, Emitter<MeditationState> emit) async {
    final bool data = await repository.postLevelCompleted(event.id);
  }
}
