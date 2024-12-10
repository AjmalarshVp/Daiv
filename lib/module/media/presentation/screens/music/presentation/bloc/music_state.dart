part of 'music_bloc.dart';

sealed class MusicState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialState extends MusicState {
  InitialState();
}

class ShowAllShakePlaylist extends MusicState {
  final List<Song> song;

  ShowAllShakePlaylist({required this.song});
}

class ShowArtistSongs extends MusicState {
  final GetArtistAlbumByIdModel artistOrAlbumSongs;

  ShowArtistSongs({required this.artistOrAlbumSongs});
}

class UserPlaylistCreateState extends MusicState {
  final String msg;

  UserPlaylistCreateState({required this.msg});
}

class UserPlaylist extends MusicState {
  final List<Song> content;

  UserPlaylist({required this.content});
}

class SongAddedToPlaylistState extends MusicState {
  final bool result;

  SongAddedToPlaylistState({required this.result});
}

class TrendingSongs extends MusicState {
  final List<Song> trendingSongs;

  TrendingSongs({required this.trendingSongs});
}
