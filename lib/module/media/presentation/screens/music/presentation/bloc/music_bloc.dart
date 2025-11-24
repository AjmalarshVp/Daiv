import 'dart:async';

import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/album_model.dart'
    as album;
import 'package:daiv/module/media/presentation/screens/music/data/artist_model.dart'
    as artist;
import 'package:daiv/module/media/presentation/screens/music/data/create_playlist_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/getPlayList_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/music_category.dart';
import 'package:daiv/module/media/presentation/screens/music/data/music_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';
import 'package:daiv/module/media/presentation/screens/music/domain/gallery_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'music_event.dart';
part 'music_state.dart';

class MusicBloc extends Bloc<MusicEvent, MusicState> {
  late MusicRepository repository;
  List<Song> songs = [];

  MusicBloc({required this.repository}) : super(InitialState()) {
    on<FetchMusicCategory>(_fetchCategory);
    on<FetchMusicCategoryById>(_fetchCategoryById);
    on<CreatePlaylist>(_createPlaylist);
    on<GetUserAllPlayList>(_getAllPlayList);
    on<GetDailyMixSong>(_getDailyMix);
    on<GetAlbumSongs>(_getAllAlbumSongs);
    on<GetArtist>(_getAllArtist);
    on<AddSongToPlayList>(_addSongToPlayList);
    on<RemoveSongFromPlayList>(_removeSongFromPlayList);
    on<FetchPlayListSongById>(_getPlayList);
    on<LikeUnlikeMusic>(_likeUnLikeMusics);
    on<LikeUnLikeSong>(_likeUnLikeSong);
  }

  Future<void> _fetchCategory(FetchMusicCategory event, emit) async {
    emit(ShowLoadingIndicator());

    try {
      List<MusicCategory> response = await repository.getMusicCategory();

      if (response.isNotEmpty) {
        emit(HideLoadingIndicator());
        emit(FetchMusicCategoryState(musicCategory: response));
      } else {
        emit(HideLoadingIndicator());
      }
    } on NetworkResponseModel {
      emit(HideLoadingIndicator());
    }
  }

  Future<void> _fetchCategoryById(FetchMusicCategoryById event, emit) async {
    emit(ShowLoadingIndicator());

    try {
      List<SongResponseList> response =
          await repository.getMusicCategoryById(event.id);

      if (response.isNotEmpty) {
        emit(HideLoadingIndicator());
        emit(FetchMusicCategoryByIdState(
            songResponseList: response, id: event.id));
      } else {
        emit(HideLoadingIndicator());
        emit(FetchMusicCategoryByIdState(
            songResponseList: response, id: event.id));
      }
    } on NetworkResponseModel {
      emit(HideLoadingIndicator());
    }
  }

  Future<void> _createPlaylist(CreatePlaylist event, emit) async {
    try {
      CreatePlaylistModel response =
          await repository.createPlayList(event.name);
      if (response.id != null) {
        await _getAllPlayList(GetUserAllPlayList(), emit);
      } else {
        emit(HideLoadingIndicator());
      }
    } on NetworkResponseModel {
      emit(HideLoadingIndicator());
    }
  }

  Future<void> _getAllPlayList(GetUserAllPlayList event, emit) async {
    emit(ShowLoadingIndicator());

    try {
      List<PlayListData> response = await repository.getPlayList();

      if (response.isNotEmpty) {
        emit(HideLoadingIndicator());
        emit(UserPlaylist(playList: response));
      } else {
        emit(HideLoadingIndicator());
      }
    } on NetworkResponseModel {
      emit(HideLoadingIndicator());
    }
  }

  Future<void> _getDailyMix(GetDailyMixSong event, emit) async {
    emit(DailyMixLoadingIndicator());

    try {
      List<SongResponseList> response = await repository.getDailyMix();
      print('daily mix $response');

      if (response.isNotEmpty) {
        emit(DailyMixHideLoadingIndicator());
        emit(DailyMixSongListState(songs: response));
      } else {
        emit(DailyMixHideLoadingIndicator());
      }
    } on NetworkResponseModel {
      emit(DailyMixHideLoadingIndicator());
    }
  }

  Future<void> _getAllAlbumSongs(GetAlbumSongs event, emit) async {
    // emit(Album());

    try {
      final response = await repository.getAllAlbumSongs();

      if (response.content.isNotEmpty) {
        emit(DailyMixHideLoadingIndicator());
        emit(FetchPopularAlbumsState(response));
      } else {
        emit(DailyMixHideLoadingIndicator());
      }
    } on NetworkResponseModel {
      emit(DailyMixHideLoadingIndicator());
    }
  }

  Future<void> _getAllArtist(GetArtist event, emit) async {
    emit(DailyMixLoadingIndicator());

    try {
      final response = await repository.getArtist();

      if (response.content.isNotEmpty) {
        emit(DailyMixHideLoadingIndicator());
        emit(FetchArtistsState(response));
      } else {
        emit(DailyMixHideLoadingIndicator());
      }
    } on NetworkResponseModel {
      emit(DailyMixHideLoadingIndicator());
    }
  }

  Future<void> _addSongToPlayList(AddSongToPlayList event, emit) async {
    // emit(DailyMixLoadingIndicator());

    try {
      bool response =
          await repository.addSongToPlaylist(event.songId, event.playListId);
      if (response) {
        emit(MusicAddedToPlayListSuccess(added: response));
        emit(DailyMixHideLoadingIndicator());
      } else {
        emit(MusicAddedToPlayListSuccess(added: false));

        emit(DailyMixHideLoadingIndicator());
      }
    } on NetworkResponseModel {
      emit(DailyMixHideLoadingIndicator());
    }
  }

  Future<void> _removeSongFromPlayList(
      RemoveSongFromPlayList event, emit) async {
    try {
      bool response = await repository.removeSongFromPlayList(
          event.songId, event.playListId);
      if (response) {
        emit(MusicRemoveFromPlayList(removed: response));
      } else {
        emit(MusicRemoveFromPlayList(removed: false));
      }
    } on NetworkResponseModel {
      emit(MusicRemoveFromPlayList(removed: false));
    }
  }

  Future<void> _getPlayList(FetchPlayListSongById event, emit) async {
    emit(ShowLoadingIndicator());

    try {
      List<SongResponseList> response =
          await repository.getPlayListById(event.playListId);

      emit(HideLoadingIndicator());
      emit(PlayListSongs(songs: response));
    } on NetworkResponseModel {
      emit(HideLoadingIndicator());
    }
  }

  _likeUnLikeMusics(LikeUnlikeMusic event, Emitter<MusicState> emit) async {
    bool res = await repository.likeMusic(event.songId);
    emit(SongLikedState(data: res));
  }

  void _likeUnLikeSong(
    LikeUnLikeSong event,
    Emitter<MusicState> emit,
  ) async {
    bool res = await repository.likeMusic(event.songId);
    if (res) {
      print('inside if');
      emit(MusicLikeState());
    } else {
      print('inside else');
      emit(MusicUnLikeState());
    }
  }
}
