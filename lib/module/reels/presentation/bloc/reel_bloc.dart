import 'dart:async';
import 'dart:math';

import 'package:camera/camera.dart';
import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/profile/data/model/other_profile_reels_model.dart';
import 'package:daiv/module/reels/data/model/add_reel_model.dart';
import 'package:daiv/module/reels/data/model/my_reels_model.dart';
import 'package:daiv/module/reels/data/model/reels_model.dart';
import 'package:daiv/module/reels/domain/repositories/reel_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'reel_event.dart';
part 'reel_state.dart';

class ReelBloc extends Bloc<ReelEvent, ReelState> {
  final ReelApi reelApi;

  ReelBloc({required this.reelApi}) : super(EmptyState()) {
    on<AddReel>(_addReel);
    on<GetMyReels>(_getMyReels);
    on<GetReels>(_getReels);
    on<DeleteReel>(_deleteReels);
    on<FollowUnFollow>(_followUnFollow);
    on<InteractWithReelEvent>(_interactWithReelEvent);
    on<GetOtherUserReelsEvent>(_getOtherUserReelsEvent);
  }

  _addReel(AddReel addReel, Emitter<ReelState> emit) async {
    emit(Uploading());

    final AddReelModel addReelReq = AddReelModel(
        description: addReel.description,
        reelsVideo: addReel.reelsVideo,
        duration: addReel.duration.toString());

    try {
      bool status = await reelApi.addReel(addReelReq);

      if (status) {
        emit(ReelAdded());
      } else {
        emit(Error(errorMessage: "Something went wrong."));
      }
    } on NetworkResponseModel catch (e) {
      emit(Error(errorMessage: e.message));
    }
  }

  _getMyReels(GetMyReels reels, Emitter<ReelState> emit) async {
    try {
      MyReelsModel data = await reelApi.getMyReels();

      if (reels.isMyProfile) {
        data.content.insert(
            0,
            MyReelContent(
              id: 0,
              description: '',
              reelsVideo: MyReelsVideo(filePath: ''),
              fullName: '',
              profilePicturePath: '',
              likeCount: 0, isLiked: false,
            )); // Adding dummy content to show Add Clip Widget at first index
      }
      emit(MyReels(data: data));
    } on NetworkResponseModel catch (e) {
      emit(Error(errorMessage: e.message));
    }
  }

  _getReels(GetReels reels, Emitter<ReelState> emit) async {
    emit(ReelsLoadingState());
    try {
      ReelsModel data = await reelApi.getReels();
      emit(Reels(data: data));
    } on NetworkResponseModel catch (e) {
      emit(Error(errorMessage: e.message));
    }
  }

  _deleteReels(DeleteReel reels, Emitter<ReelState> emit) async {
    try {
      bool data = await reelApi.deleteReel(reels.id);
    } on NetworkResponseModel catch (e) {
      emit(Error(errorMessage: e.message));
    }
  }

  _followUnFollow(FollowUnFollow reels, Emitter<ReelState> emit) async {
    bool data = await reelApi.follow(reels.id);
    emit(FollowState(res: data, isPopUp: reels.isPopUp));
  }

  void _interactWithReelEvent(
    InteractWithReelEvent event,
    Emitter<ReelState> emit,
  ) async {
    try {
      final res = await reelApi.interactWithReel(
        reelsId: event.reelId,
        isLiked: event.isLiked,
        isShared: event.isShared,
      );
      emit(ReelInteractionState(res));
    } catch (e) {
      emit(ReelInteractionState(false));
    }
  }

  Future<void> _getOtherUserReelsEvent(GetOtherUserReelsEvent event, Emitter<ReelState> emit) async {
    try {
      final res = await reelApi.getOtherUserReels(event.userId);
      emit(OtherUserReelsFetchedState(res));
    } catch (e) {
      return;
    }
  }
}
