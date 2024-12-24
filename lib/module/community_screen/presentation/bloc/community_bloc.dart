import 'package:daiv/module/community_screen/data/community_temple_model.dart';
import 'package:daiv/module/community_screen/domain/i_community_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'community_event.dart';
part 'community_state.dart';

class CommunityBloc extends Bloc<CommunityEvent, CommunityState> {
  final ICommunityRepository _repository;
  CommunityBloc(this._repository) : super(CommunityInitialState()) {
    on<GetCommunityEvent>(_getCommunityEvent);
  }

  void _getCommunityEvent(
    GetCommunityEvent event,
    Emitter<CommunityState> emit,
  ) async {
    emit(CommunitiesLoadingState());
    try {
      final res = await _repository.getCommunities();
      return emit(CommunityFetchedState(res));
    } catch (e) {
      return emit(ErrorFetchingCommunityState(e.toString()));
    }
  }
}
