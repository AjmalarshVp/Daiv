import '../../data/album_model.dart' show SongResponseList;

class MusicListArgs {
  final String appBarName;
  final List<dynamic> songs;
  final bool showArtistName;

  MusicListArgs(
      {required this.appBarName,
      required this.songs,
      this.showArtistName = true});
}
