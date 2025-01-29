import 'package:daiv/module/media/presentation/screens/music/data/album_model.dart'
    as album;
import 'package:daiv/module/media/presentation/screens/music/data/artist_model.dart'
    as artist;
import 'package:daiv/module/media/presentation/screens/music/data/getPlayList_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/music_category.dart';
import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';

import '../data/create_playlist_model.dart';

abstract class MusicRepository {
  Future<List<MusicCategory>> getMusicCategory();

  Future<List<SongResponseList>> getMusicCategoryById(int id);

  Future<CreatePlaylistModel> createPlayList(String name);

  Future<List<PlayListData>> getPlayList();

  Future<List<SongResponseList>> getDailyMix();

  Future<album.AlbumModel> getAllAlbumSongs();

  Future<artist.ArtistModel> getArtist();

  Future<bool> addSongToPlaylist(int songId, int playListId);

  Future<bool> removeSongFromPlayList(int songId, int playListId);

  Future<List<SongResponseList>> getPlayListById(int playListId);
  Future<bool> likeMusic(int songId);
}
