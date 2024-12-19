import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';

class MusicListArgs {
  final String appBarName;
  final List<SongResponseList> songs;

  MusicListArgs({required this.appBarName, required this.songs});
}
