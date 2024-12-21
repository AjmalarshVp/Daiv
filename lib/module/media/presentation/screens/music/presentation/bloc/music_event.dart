part of 'music_bloc.dart';

sealed class MusicEvent {
  MusicEvent();
}

class FetchMusicCategory extends MusicEvent {}

class FetchMusicCategoryById extends MusicEvent {
  final int id;

  FetchMusicCategoryById({required this.id});
}

class CreatePlaylist extends MusicEvent {
  final String name;

  CreatePlaylist({required this.name});
}

class GetUserAllPlayList extends MusicEvent {}

class GetDailyMixSong extends MusicEvent {}

class GetAlbumSongs extends MusicEvent {}

class AddSongToPlayList extends MusicEvent {
  final int songId;
  final int playListId;

  AddSongToPlayList({required this.playListId, required this.songId});
}

class FetchPlayListSongById extends MusicEvent {
  final int playListId;

  FetchPlayListSongById({
    required this.playListId,
  });
}

class AddToSongFav extends MusicEvent {
  final int songId;

  AddToSongFav({required this.songId});
}

class GetAlbum extends MusicEvent {}

class GetArtist extends MusicEvent {}
class GetAllArtist extends MusicEvent {}
