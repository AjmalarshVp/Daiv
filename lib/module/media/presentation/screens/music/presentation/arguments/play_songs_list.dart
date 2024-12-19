import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';

class PlaySongsListArgs {
  final String appBar;
  final int id;
  final List<SongResponseList> songResponseList;

  PlaySongsListArgs(
      {required this.id, required this.appBar, required this.songResponseList});
}
