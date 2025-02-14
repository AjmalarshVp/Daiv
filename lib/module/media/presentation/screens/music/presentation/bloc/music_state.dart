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
  final int id;

  FetchMusicCategoryByIdState({
    required this.songResponseList,
    required this.id,
  });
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
  @override
  List<Object> get props => [songs.length];
}

final class FetchPopularAlbumsState extends MusicState {
  final album.AlbumModel albums;

  FetchPopularAlbumsState(this.albums);
}

final class FetchArtistsState extends MusicState {
  final artist.ArtistModel artists;

  FetchArtistsState(this.artists);
}

class SongLikedState extends MusicState {
  final bool data;

  SongLikedState({required this.data});

  @override
  List<Object> get props => [data];
}

class MusicLikeState extends MusicState{}

class MusicUnLikeState extends MusicState{}

class SongLikeErrorState extends MusicState {
  final String errorMessage;

  SongLikeErrorState({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}

final class MusicAddedToPlayListSuccess extends MusicState {
  final bool added;

  MusicAddedToPlayListSuccess({required this.added});
}

final class MusicRemoveFromPlayList extends MusicState {
  final bool removed;

  MusicRemoveFromPlayList({required this.removed});
}
