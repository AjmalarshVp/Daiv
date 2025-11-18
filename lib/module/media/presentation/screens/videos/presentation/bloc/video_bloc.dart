import 'dart:math';

import 'package:daiv/module/media/presentation/screens/videos/domain/video_repo.dart';
import 'package:daiv/module/media/presentation/screens/videos/model/get_category_model.dart';
import 'package:daiv/module/media/presentation/screens/videos/model/recently_played_model.dart';
import 'package:daiv/module/media/presentation/screens/videos/model/video_by_category_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'video_event.dart';

part 'video_state.dart';

class VideoBloc extends Bloc<VideoEvent, VideoState> {
  late VideoRepo repository;

  VideoBloc(this.repository) : super(VideoInitial()) {
    on<GetAllCategory>(_getAllCategory);
    on<GetCategoryVideo>(_getCategoryVideo);
    on<GetAllTrendingVideo>(_getAllTrendingVideo);
    on<SetRecentVideo>(_setRecentVideo);
    on<GetAllRecentVideo>(_getAllRecentVideo);
    on<DoFavEvent>(_doFavEvent);
  }

  _getAllCategory(GetAllCategory event, Emitter<VideoState> emit) async {
    List<VideoCategoryModel> categoryModel = await repository.getAllCategory();

    emit(AllCategoryState(categoryModel: categoryModel));
    categoryModel.forEach((element){
      print("Category Model:"+element.id.toString());
      print("Category Model:"+element.name.toString());
      print("Category Model:"+element.noOfVideos.toString());
    });

  }

  _getCategoryVideo(GetCategoryVideo event, Emitter<VideoState> emit) async {
    List<VideoContent> model = await repository.getVideoByCategoryId(event.id);
    // print("List Of Videos 1111:"+model.length.toString());
    emit(CategoryVideos(model: model));
  }

  _getAllTrendingVideo(
      GetAllTrendingVideo event, Emitter<VideoState> emit) async {
    List<VideoContent> model = await repository.getAllTrendingVideo();
    // print("List Of Videos:"+model.length.toString());
    emit(TrendingVideosState(model: model));
  }

  _setRecentVideo(SetRecentVideo event, Emitter<VideoState> emit) async {
    bool result = await repository.postForRecentVideo(event.id);
  }

  _getAllRecentVideo(GetAllRecentVideo event, Emitter<VideoState> emit) async {
    List<RecentlyPlayedContent> result = await repository.getAllRecentVideo();

    emit(RecentVideosState(model: result));
  }

  _doFavEvent(DoFavEvent event, Emitter<VideoState> emit) async {
    bool result = await repository.putForFavVideo(event.id);
    emit(FavState(result: result, id: int.parse(event.id)));
  }
}
