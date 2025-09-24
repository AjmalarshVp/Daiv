import 'package:bloc/bloc.dart';
import 'package:daiv/module/home_screen/data/home_screen_reel.dart';
import 'package:meta/meta.dart';

import '../../domain/ihome_clip_repository.dart';

part 'home_clip_event.dart';

part 'home_clip_state.dart';

class HomeClipBloc extends Bloc<HomeClipEvent, HomeClipState> {
  final IHomeClipRepository repository;

  HomeClipBloc(this.repository) : super(HomeClipInitial()) {
    on<GetHomeScreenClip>(_getHomeScreenClip);
    on<InteractWithReelEvent>(_interactWithReelEvent);
  }

  Future<void> _getHomeScreenClip(
      GetHomeScreenClip event, Emitter<HomeClipState> emit) async {
    try {
      List<HomeScreeReelData> content = await repository.getHomeScreenReel();
      return emit(GetHomeScreenReelsState(data: content));
    } catch (e) {
      return emit(GetHomeScreenReelsError());
    }
  }

  void _interactWithReelEvent(
    InteractWithReelEvent event,
    Emitter<HomeClipState> emit,
  ) async {
    try {
      final res = await repository.interactWithReel(
        reelsId: event.reelId,
        isLiked: event.isLiked,
        isShared: event.isShared,
      );
      emit(ReelInteractionState(res));
    } catch (e) {
      emit(ReelInteractionState(false));
    }
  }
}
