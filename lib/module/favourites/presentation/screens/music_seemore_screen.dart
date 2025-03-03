import 'package:daiv/common_import.dart';
import 'package:daiv/module/favourites/presentation/bloc/fav_bloc.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/song_player_argumets.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../domain/fav_repo_impl.dart';

class MusicSeeMoreScreen extends StatefulWidget {
  const MusicSeeMoreScreen({
    super.key,
  });

  @override
  State<MusicSeeMoreScreen> createState() => _MusicSeeMoreScreenState();
}

class _MusicSeeMoreScreenState extends State<MusicSeeMoreScreen> {
  late FavBloc _bloc;

  @override
  void initState() {
    _bloc = FavBloc(FavRepoImpl())..add(GetFavMusics());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return CustomScaffold(
      appBar: CustomAppBar(title: appLocalization.music),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: BlocProvider(
            create: (context) => _bloc,
            child: BlocConsumer<FavBloc, FavState>(
              listener: (context, state) {
                if (state is MusicsLikeState) {
                  _bloc.add(GetFavMusics());
                }
              },
              builder: (context, state) {
                if (state is FavMusicsState) {
                  return Column(
                    children: [
                      ListView.builder(
                        shrinkWrap: true,
                        itemCount: state.data.length,
                        itemBuilder: (context, index) {
                          final musicItem = state.data[index];
                          return GestureDetector(
                            onTap: () {
                              context.push(
                                Routes.songPlayerScreen,
                                extra: SongPLayerArguments(
                                  index: index,
                                  songs: state.data,
                                ),
                              );
                            },
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 16.h),
                              child: Row(
                                children: [
                                  Container(
                                    width: 51,
                                    height: 51,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      image: DecorationImage(
                                        image: NetworkImage(
                                            musicItem.songImage.filePath),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          musicItem.songName,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            fontFamily: 'Text/font family/body',
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          musicItem.singerName,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFF4C4C4C),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  CustomSvgIcons(
                                    onTap: () {
                                      _bloc.add(
                                          LikeUnLikeMusics(id: musicItem.id));
                                    },
                                    icon: SvgIcons.favoriteheart,
                                    width: 16,
                                    height: 15,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                    ],
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
