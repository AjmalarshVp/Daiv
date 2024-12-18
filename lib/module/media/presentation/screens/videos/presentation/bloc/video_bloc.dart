import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'video_event.dart';
part 'video_state.dart';

class VideoBloc extends Bloc<VideoEvent, VideoState> {
  VideoBloc() : super(VideoInitial()) {
    on<GetCategoryVideo>(_getCategoryVideo);
  }
  _getCategoryVideo(GetCategoryVideo event, Emitter<VideoState> emit) {
    emit(CategoryVideo());
  }
}
