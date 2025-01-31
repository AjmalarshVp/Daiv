import 'dart:async';

import 'package:daiv/module/community_screen/data/community_posts_model.dart';
import 'package:daiv/module/community_screen/data/community_temple_model.dart';
import 'package:daiv/module/community_screen/domain/i_community_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'community_event.dart';
part 'community_state.dart';

class CommunityBloc extends Bloc<CommunityEvent, CommunityState> {
  final ICommunityRepository _repository;
  CommunityBloc(this._repository) : super(CommunityInitialState()) {
    on<GetCommunityEvent>(_getCommunityEvent);
    on<GetCommunityPostsEvent>(_getCommunityPostsEvent);
    on<JoinCommunityEvent>(_joinCommunityEvent);
    on<LikeCommunityPostEvent>(_likeCommunityPostEvent);
  }

  void _getCommunityEvent(
    GetCommunityEvent event,
    Emitter<CommunityState> emit,
  ) async {
    emit(CommunitiesLoadingState());
    try {
      final res = await _repository.getCommunities(currPage: event.currPage);
      return emit(CommunityFetchedState(res));
    } catch (e) {
      return emit(ErrorFetchingCommunityState(e.toString()));
    }
  }

  void _getCommunityPostsEvent(
    GetCommunityPostsEvent event,
    Emitter<CommunityState> emit,
  ) async {
    emit(CommunitiesLoadingState());
    try {
      print('in bloc');
      final res = await _repository.getCommunityDetails(event.templeId);
      return emit(CommunityPostsFetchedState(res));
    } catch (e) {
      return emit(ErrorLoadingCommunityPostsState(e.toString()));
    }
  }

  void _joinCommunityEvent(
    JoinCommunityEvent event,
    Emitter<CommunityState> emit,
  ) async {
    emit(CommunitiesLoadingState());
    try {
      final res = await _repository.joinCommunity(event.commId);
      return emit(CommunityJoinedState(res));
    } catch (e) {
      return emit(CommunityJoinedState(false));
    }
  }

  void _likeCommunityPostEvent(
    LikeCommunityPostEvent event,
    Emitter<CommunityState> emit,
  ) async {
    try {
      final res = await _repository.likeCommunityPost(event.commPostId);
      return emit(CommunityPostLikedState(res));
    } catch (e) {
      return emit(CommunityPostLikedState(false));
    }
  }
}
