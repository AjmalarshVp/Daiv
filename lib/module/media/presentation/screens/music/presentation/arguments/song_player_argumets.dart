import 'package:daiv/module/media/presentation/screens/music/data/music_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';
class SongPLayerArguments {
  final List<SongResponseList> songs;
  final int index;

  SongPLayerArguments({required this.index, required this.songs});
}
