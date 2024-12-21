import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/media/presentation/screens/music/data/album_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/artist_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/create_playlist_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/dailymix_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/getPlayList_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/music_category.dart';
import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';
import 'package:daiv/module/media/presentation/screens/music/domain/gallery_repo.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/create_playlist.dart';
import 'package:daiv/module/temple/model/arti_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';
import 'package:dio/dio.dart';

class MusicRepositoryImpl extends MusicRepository {
  final NetworkService networkService = NetworkService();

  @override
  Future<List<MusicCategory>> getMusicCategory() async {
    NetworkResponseModel response = await networkService.get(
        endpoint: ApiEndPoints.musicCategory,
        queryParameters: {"page": 0, "size": 10});

    if (response.error) {
      return [];
      // throw response;
    }

    MusicCategoryModel categoryModel =
        MusicCategoryModel.fromJson(response.body);

    List<MusicCategory>? category = categoryModel.musicCategory;

    return category ?? [];
  }

  @override
  Future<List<SongResponseList>> getMusicCategoryById(int id) async {
    NetworkResponseModel response = await networkService.get(
        endpoint: "${ApiEndPoints.musicCategoryById}/$id");
    // queryParameters: {"page": 0, "size": 10});

    if (response.error) {
      return [];
    }

    SongModel categoryModel = SongModel.fromJson(response.body);
    List<SongResponseList> songs = categoryModel.songResponseList ?? [];

    return songs;
  }

  @override
  Future<List<PlayListData>> getPlayList() async {
    NetworkResponseModel response =
        await networkService.get(endpoint: ApiEndPoints.getAllPlayList);

    if (response.error) {
      return [];
    }

    PlayList playList = PlayList.fromJson(response.body);
    List<PlayListData>? songs = playList.content ?? [];

    return songs;
  }

  @override
  Future<CreatePlaylistModel> createPlayList(String name) async {
    var data = FormData.fromMap({
      'playlistName': name,
    });

    NetworkResponseModel response = await networkService.post(
        endpoint: ApiEndPoints.createPlayList, formData: data);

    if (response.error) {
      return CreatePlaylistModel();
    }

    CreatePlaylistModel categoryModel =
        CreatePlaylistModel.fromJson(response.body);

    return categoryModel;
  }

  @override
  Future<List<SongResponseList>> getDailyMix() async {
    NetworkResponseModel response =
        await networkService.get(endpoint: ApiEndPoints.dailyMixMusic);
    // queryParameters: {"page": 0, "size": 10});

    if (response.error) {
      return [];
    }

    DailyMixSongs songModel = DailyMixSongs.fromJson(response.body);
    List<SongResponseList> songs = songModel.content ?? [];

    return songs;
  }

  @override
  Future<List<SongResponseList>> getAllAlbumSongs() async {
    NetworkResponseModel response =
        await networkService.get(endpoint: ApiEndPoints.getAllAlbum);

    if (response.error) {
      return [];
    }

    SongModel songModel = SongModel.fromJson(response.body);
    List<SongResponseList> songs = songModel.songResponseList ?? [];

    return songs;
  }

  @override
  Future<List<SongResponseList>> getArtist() async {
    NetworkResponseModel response =
        await networkService.get(endpoint: ApiEndPoints.getAllArtist);
    if (response.error) {
      return [];
    }
    SongModel songModel = SongModel.fromJson(response.body);
    List<SongResponseList> songs = songModel.songResponseList ?? [];

    return songs;
  }

  @override
  Future<bool> addSongToPlaylist(int songId, int playListId) async {
    NetworkResponseModel response = await networkService.post(
        endpoint: ApiEndPoints.addSongToPlayList(songId, playListId));
    if (response.error) {
      return false;
    }
    // SongModel songModel = SongModel.fromJson(response.body);
    // List<SongResponseList> songs = songModel.songResponseList ?? [];

    return response.body ?? false;
  }

  @override
  Future<List<SongResponseList>> getPlayListById(int playListId) async {
    NetworkResponseModel response = await networkService.get(
        endpoint: ApiEndPoints.fetchPlayListSongById(playListId));
    if (response.error) {
      return [];
    }
    SongModel songModel = SongModel.fromJson(response.body);
    List<SongResponseList> songs = songModel.songResponseList ?? [];

    return songs;
  }

  @override
  Future<bool> toggleFav(int songId) async {
    NetworkResponseModel response =
        await networkService.post(endpoint: ApiEndPoints.toggleSongFav(songId));
    if (response.error) {
      return false;
    }
    // SongModel songModel = SongModel.fromJson(response.body);
    // List<SongResponseList> songs = songModel.songResponseList ?? [];

    return response.body ?? false;
  }

  @override
  Future<AlbumModel> getAlbum() async {
    NetworkResponseModel response =
        await networkService.get(endpoint: ApiEndPoints.getAllAlbum);
    if (response.error) {
      return AlbumModel();
    }
    AlbumModel songModel = AlbumModel.fromJson(response.body);

    return songModel;
  }

  @override
  Future<ArtistMode> getAllArtist() async {
    NetworkResponseModel response =
        await networkService.get(endpoint: ApiEndPoints.getAllArtist);
    if (response.error) {
      return ArtistMode();
    }
    ArtistMode songModel = ArtistMode.fromJson(response.body);

    return songModel;
  }
}
