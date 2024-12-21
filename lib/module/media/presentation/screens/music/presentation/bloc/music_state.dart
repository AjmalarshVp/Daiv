part of 'music_bloc.dart';

sealed class MusicState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialState extends MusicState {
  InitialState();
}

class ShowArtistSongs extends MusicState {
  final GetArtistAlbumByIdModel artistOrAlbumSongs;

  ShowArtistSongs({required this.artistOrAlbumSongs});
}

class UserPlaylistCreateState extends MusicState {
  final CreatePlaylistModel playlistModel;

  UserPlaylistCreateState({required this.playlistModel});
}

class UserPlaylist extends MusicState {
  final List<PlayListData> playList;

  UserPlaylist({required this.playList});
}

class SongAddedToPlaylistState extends MusicState {
  final bool result;

  SongAddedToPlaylistState({required this.result});
}

class TrendingSongs extends MusicState {
  final List<Song> trendingSongs;

  TrendingSongs({required this.trendingSongs});
}

class FetchMusicCategoryState extends MusicState {
  final List<MusicCategory> musicCategory;

  FetchMusicCategoryState({required this.musicCategory});
}

class FetchMusicCategoryByIdState extends MusicState {
  final List<SongResponseList> songResponseList;

  FetchMusicCategoryByIdState({required this.songResponseList});
}

class DailyMixSongListState extends MusicState {
  final List<SongResponseList> songs;

  DailyMixSongListState({required this.songs});
}

class ShowLoadingIndicator extends MusicState {}

class HideLoadingIndicator extends MusicState {}

class DailyMixLoadingIndicator extends MusicState {}

class DailyMixHideLoadingIndicator extends MusicState {}

class PlayListSongs extends MusicState {
  final List<SongResponseList> songs;

  PlayListSongs({required this.songs});
}

class FavLoadingIndicator extends MusicState {}

class HideFavLoading extends MusicState {}

class AddedToFavState extends MusicState {
  final bool isFav;

  AddedToFavState({required this.isFav});
}

class GetAlbumState extends MusicState {
  final AlbumModel albumModel;

  GetAlbumState({required this.albumModel});
}

class GetArtistState extends MusicState {
  final ArtistMode artistMode;

  GetArtistState({required this.artistMode});
}

class AlbumLoadingIndicator extends MusicState {}

class HideAlbumLoading extends MusicState {}
class ArtistLoadingIndicator extends MusicState {}

class HideArtistLoading extends MusicState {}