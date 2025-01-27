import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_list_args.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../../common_import.dart';
import '../../../../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../domain/gallery_repo_impl.dart';
import '../bloc/music_bloc.dart';

class FavouritesHamburger {
  static void show(BuildContext context, int id, bool fav, String songName) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final _musicBloc = MusicBloc(repository: MusicRepositoryImpl());

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return BlocProvider(
          create: (context) => _musicBloc,
          child: StatefulBuilder(
            builder: (context, setState) {
              bool isFavourite = fav; // Initialize within StatefulBuilder

              return BlocListener<MusicBloc, MusicState>(
                listener: (context, state) {
                  if (state is SongLikedState) {
                    // Toggle the favourite state for the given song ID
                    if (state.songId == id) {
                      setState(() {
                        isFavourite =
                            !isFavourite; // Toggle the favourite state
                      });
                    }
                  } else if (state is SongLikeErrorState) {
                    // Show error message
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text(
                              "Failed to update favourite status: ${state.errorMessage}")),
                    );
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Container(
                              height: 5,
                              width: 60,
                              decoration: BoxDecoration(
                                  color: Colors.grey,
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                          ),

                          // CustomSvgIcons(icon: SvgIcons.searchIcon),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextButton.icon(
                            icon: CustomSvgIcons(
                              icon: SvgIcons.heart,
                              height: 25,
                              width: 25,
                            ),
                            label: Text(
                              isFavourite
                                  ? 'Remove from favourites'
                                  : 'Add to favourites',
                              style:
                                  style.bold18!.copyWith(color: Colors.black),
                            ),
                            onPressed: () {
                              // Trigger the API call
                              _musicBloc.add(LikeUnlikeMusic(songId: id));
                            },
                            style: TextButton.styleFrom(
                                alignment: Alignment.centerLeft),
                          ),
                          TextButton.icon(
                            icon: CustomSvgIcons(
                              icon: SvgIcons.plusIcon,
                              height: 25,
                              width: 25,
                            ),
                            label: Text(
                              'Add to playlist',
                              style:
                                  style.bold18!.copyWith(color: Colors.black),
                            ),
                            onPressed: () {
                              context.push(Routes.createPlayList,
                                  extra: PlayListArgs(songId: id));
                            },
                          ),
                          TextButton.icon(
                            icon: CustomSvgIcons(
                              icon: SvgIcons.shareIcon,
                              height: 25,
                              width: 25,
                            ),
                            label: Text(
                              'Share',
                              style:
                                  style.bold18!.copyWith(color: Colors.black),
                            ),
                            onPressed: () {
                              Share.share(songName ?? "Song");
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
