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

class GetArtist extends MusicEvent {}

class AddSongToPlayList extends MusicEvent {
  final int songId;
  final int playListId;

  AddSongToPlayList({required this.playListId, required this.songId});
}

class RemoveSongFromPlayList extends MusicEvent {
  final int songId;
  final int playListId;

  RemoveSongFromPlayList({required this.playListId, required this.songId});
}

class FetchPlayListSongById extends MusicEvent {
  final int playListId;

  FetchPlayListSongById({
    required this.playListId,
  });
}

class LikeUnlikeMusic extends MusicEvent {
  final int songId;

  LikeUnlikeMusic({required this.songId});
}

class LikeUnLikeSong extends MusicEvent{
  final int songId;

  LikeUnLikeSong({required this.songId});
}
