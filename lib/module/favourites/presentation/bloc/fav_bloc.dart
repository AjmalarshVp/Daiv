import 'package:daiv/module/favourites/data/video_model.dart';
import 'package:daiv/module/favourites/domain/fav_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'fav_event.dart';
part 'fav_state.dart';

class FavBloc extends Bloc<FavEvent, FavState> {
  late FavRepo repository;
  FavBloc(this.repository) : super(FavInitial()) {
    on<GetFavVideos>(_getFavVideos);
  }
  _getFavVideos(FavEvent event, Emitter<FavState> emit) async {
    List<FavVideo> data = await repository.getAllFavVideo();
    emit(FavVideosState(data: data));
  }
}
