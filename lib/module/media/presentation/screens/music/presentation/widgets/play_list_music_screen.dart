import 'package:daiv/common_import.dart';
import 'package:daiv/module/media/presentation/screens/music/domain/gallery_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_songs_list.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/bloc/music_bloc.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/music_list.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class PlayListMusicScreen extends StatefulWidget {
  final PlaySongsListArgs args;

  const PlayListMusicScreen({super.key, required this.args});

  @override
  State<PlayListMusicScreen> createState() => _PlayListMusicScreenState();
}

class _PlayListMusicScreenState extends State<PlayListMusicScreen> {
  late MusicBloc musicBloc;

  @override
  void initState() {
    musicBloc = MusicBloc(repository: MusicRepositoryImpl())
      ..add(FetchPlayListSongById(playListId: widget.args.id));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => musicBloc,
      child: BlocListener<MusicBloc, MusicState>(
        listener: (context, state) {
          if (state is MusicRemoveFromPlayList) {
            musicBloc.add(FetchPlayListSongById(playListId: widget.args.id));
            CustomSnackBar(context: context, message: appLocalizations.removedFromFavorites)
                .showSuccess();
          }
        },
        child: CustomScaffold(
          appBar: CustomAppBar(
            title: widget.args.appBar,
            backGroundColor: Colors.white,
          ),
          body: BlocBuilder<MusicBloc, MusicState>(
            buildWhen: (pre, cur) {
              return (cur is PlayListSongs);
            },
            builder: (context, state) {
              if (state is PlayListSongs) {
                return MusicList(
                  categoryName: "",
                  musicData: state.songs,
                  addToPlaylist: false,
                  playListId: widget.args.id,
                  musicBloc: musicBloc,
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
