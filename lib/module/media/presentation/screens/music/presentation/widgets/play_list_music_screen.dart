import 'package:daiv/common_import.dart';
import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';
import 'package:daiv/module/media/presentation/screens/music/domain/gallery_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/music_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_songs_list.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/bloc/music_bloc.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/music_list.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PlayListMusicScreen extends StatefulWidget {
  final PlaySongsListArgs args;

  const PlayListMusicScreen({super.key, required this.args});

  @override
  State<PlayListMusicScreen> createState() => _PlayListMusicScreenState();
}

class _PlayListMusicScreenState extends State<PlayListMusicScreen> {
  late MusicBloc musicBloc;
  List<SongResponseList> songs = [];
  bool isLoading = true;

  @override
  void initState() {
    musicBloc = MusicBloc(repository: MusicRepositoryImpl())
      ..add(FetchPlayListSongById(playListId: widget.args.id));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => musicBloc,
      child: BlocListener<MusicBloc, MusicState>(
        listener: (context, state) {
          if (state is ShowLoadingIndicator) {
            isLoading = true;
          }
          if (state is HideLoadingIndicator) {
            isLoading = false;
          }
          if (state is PlayListSongs) {
            isLoading = false;
            songs = state.songs;
          }
        },
        child: CustomScaffold(
          appBar: CustomAppBar(
            title: widget.args.appBar,
            backGroundColor: Colors.white,
          ),
          body: BlocBuilder<MusicBloc, MusicState>(
            builder: (context, state) {
              return
                  // isLoading
                  //   ? const Center(
                  //       child: CircularProgressIndicator(),
                  //     )
                  //   :
                  ListView.builder(
                itemCount: widget.args.songResponseList.length,
                itemBuilder: (context, index) => MusicList(
                  categoryName: "",
                  musicData: widget.args.songResponseList,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
