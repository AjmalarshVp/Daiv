import 'package:daiv/module/favourites/data/book_model.dart';
import 'package:daiv/module/favourites/data/music_model.dart';
import 'package:daiv/module/favourites/data/temple_model.dart';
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
    on<GetFavMusics>(_getFavMusics);
    on<GetFavBooks>(_getFavBook);
    on<GetFavTemples>(_getFavTemples);
    on<LikeUnLikeMusics>(_likeUnLikeMusics);
    on<LikeUnLikeBook>(_likeUnLikeBook);
    on<LikeUnLikeVideo>(_likeUnLikeVideo);
    on<LikeUnLikeTemple>(_likeUnLikeTemple);
  }

  _getFavVideos(GetFavVideos event, Emitter<FavState> emit) async {
    List<FavVideo> data = await repository.getAllFavVideo();
    emit(FavVideosState(data: data));
  }

  _getFavMusics(GetFavMusics event, Emitter<FavState> emit) async {
    List<MusicContent> data = await repository.getAllFavMusic();
    emit(FavMusicsState(data: data));
  }

  _getFavBook(GetFavBooks event, Emitter<FavState> emit) async {
    List<FavouriteBook> data = await repository.getAllFavBook();
    emit(FavBooksState(data: data));
  }

  _getFavTemples(GetFavTemples event, Emitter<FavState> emit) async {
    List<FavTemple> data = await repository.getAllFavTemple();
    emit(FavTempleState(data: data));
  }

  _likeUnLikeMusics(LikeUnLikeMusics event, Emitter<FavState> emit) async {
    bool res = await repository.likeMusic(event.id);
    emit(MusicsLikeState(data: res));
  }

  _likeUnLikeBook(LikeUnLikeBook event, Emitter<FavState> emit) async {
    bool res = await repository.likeBook(event.id);
    add(GetFavBooks());
    emit(BookLikeState(data: res));
  }

  _likeUnLikeVideo(LikeUnLikeVideo event, Emitter<FavState> emit) async {
    bool res = await repository.likeVideo(event.id);
    add(GetFavVideos());
  } _likeUnLikeTemple(LikeUnLikeTemple event, Emitter<FavState> emit) async {
    bool res = await repository.likeTemple(event.id);
    add(GetFavTemples());
  }
}
