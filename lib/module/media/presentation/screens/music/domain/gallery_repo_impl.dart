import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/media/presentation/screens/music/data/album_model.dart'
    as album;
import 'package:daiv/module/media/presentation/screens/music/data/artist_model.dart'
    as artist;
import 'package:daiv/module/media/presentation/screens/music/data/create_playlist_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/getPlayList_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/music_category.dart';
import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';
import 'package:daiv/module/media/presentation/screens/music/domain/gallery_repo.dart';
import 'package:daiv/utils/constants/api_end_points.dart';
import 'package:dio/dio.dart';

class MusicRepositoryImpl extends MusicRepository {
  final NetworkService networkService = NetworkService();

  @override
  Future<List<MusicCategory>> getMusicCategory() async {
    NetworkResponseModel response = await networkService.get(
        endpoint: ApiEndPoints.musicCategory,
        queryParameters: {"page": 0, "size": 1000});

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
        endpoint: "${ApiEndPoints.musicCategoryById}",
        // : "${ApiEndPoints.musicCategoryById}/$id",
        queryParameters: {"categoryId": id, "page": 10, "size": 10000});
    print('getMusicCategoryById Response Body: ${response.body}');

    if (response.error) {
      return [];
    }

    SongModel categoryModel = SongModel.fromJson(response.body);
    List<SongResponseList> songs = categoryModel.songResponseList ?? [];
    print('getMusicCategoryById Parsed Songs: $songs');

    return songs;
  }

  @override
  Future<List<PlayListData>> getPlayList() async {
    NetworkResponseModel response = await networkService.get(
        endpoint: ApiEndPoints.getAllPlayList,
        queryParameters: {"page": 0, "size": 1000});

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

    if (response.error) {
      return [];
    }

    List<SongResponseList> songs = [];
    for (var i in response.body['content']) {
      songs.add(SongResponseList.fromJson(i));
    }
    print('songs daily $songs');
    return songs;
  }

  @override
  Future<album.AlbumModel> getAllAlbumSongs() async {
    NetworkResponseModel response = await networkService.get(
        endpoint: ApiEndPoints.getAllAlbum,
        queryParameters: {"page": 0, "size": 1000});

    return album.AlbumModel.fromJson(response.body);
  }

  @override
  Future<artist.ArtistModel> getArtist() async {
    NetworkResponseModel response = await networkService.get(
        endpoint: ApiEndPoints.getAllArtist,
        queryParameters: {"page": 0, "size": 1000});
    return artist.ArtistModel.fromJson(response.body);
  }

  @override
  Future<bool> addSongToPlaylist(int songId, int playListId) async {
    NetworkResponseModel response = await networkService.post(
        endpoint: ApiEndPoints.addSongToPlayList(songId, playListId));
    if (response.error) {
      return false;
    }

    return true;
  }

  @override
  Future<bool> removeSongFromPlayList(int songId, int playListId) async {
    NetworkResponseModel response = await networkService.delete(
        endpoint: ApiEndPoints.removeSongFromPlayList(songId, playListId));
    if (response.error) {
      return false;
    }

    return true;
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
  Future<bool> likeMusic(int songId) async {
    try {
      final response = await networkService.post(
        endpoint: '${ApiEndPoints.likeMusic}$songId',
      );
      if (response.error) {
        throw response;
      }
      return response.body ?? false;
    } catch (e) {
      return false;
    }
  }
}
