import 'package:daiv/module/media/presentation/screens/music/data/album_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/getPlayList_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/music_category.dart';
import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';
import 'package:daiv/module/temple/model/arti_model.dart';

import '../data/artist_model.dart';
import '../data/create_playlist_model.dart';

abstract class MusicRepository {
  Future<List<MusicCategory>> getMusicCategory();

  Future<List<SongResponseList>> getMusicCategoryById(int id);

  Future<CreatePlaylistModel> createPlayList(String name);

  Future<List<PlayListData>> getPlayList();

  Future<List<SongResponseList>> getDailyMix();

  Future<List<SongResponseList>> getAllAlbumSongs();

  Future<List<SongResponseList>> getArtist();

  Future<bool> addSongToPlaylist(int songId, int playListId);

  Future<List<SongResponseList>> getPlayListById(int playListId);

  Future<bool> toggleFav(int songId);

  Future<AlbumModel> getAlbum();

  Future<ArtistMode> getAllArtist();
}
