import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_list_args.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../../common_import.dart';
import '../../../../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../domain/gallery_repo_impl.dart';
import '../bloc/music_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FavouritesHamburger {
  Future<bool?> show(
      BuildContext playerCtx, int id, bool fav, String songName) {
    final theme = Theme.of(playerCtx);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final musicBloc = MusicBloc(repository: MusicRepositoryImpl());

    return showModalBottomSheet<bool>(
        context: playerCtx,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        builder: (context) {
          final appLocalization = AppLocalizations.of(context)!;
          return BlocProvider(
              create: (context) => musicBloc,
              child: BlocListener<MusicBloc, MusicState>(
                listener: (ctx, state) {
                  if (state is SongLikedState) {
                    ctx.pop(state.data);
                    if (state.data) {
                      CustomSnackBar(
                              context: playerCtx,
                              message: appLocalization.addedToFavorites)
                          .showSuccess();
                    } else {
                      CustomSnackBar(
                              context: playerCtx,
                              message: appLocalization.removedFromFavorites)
                          .showSuccess();
                    }
                  } else if (state is SongLikeErrorState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text(
                              "${appLocalization.failedToUpdateProfile} : ${state.errorMessage}")),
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
                              icon:
                                  fav ? SvgIcons.favFilledIcon : SvgIcons.heart,
                              height: 25,
                              width: 25,
                            ),
                            label: Text(
                              fav
                                  ? appLocalization.removeFromFav
                                  : appLocalization.addToFav,
                              style:
                                  style.bold18!.copyWith(color: Colors.black),
                            ),
                            onPressed: () {
                              // Trigger the API call
                              musicBloc.add(LikeUnlikeMusic(songId: id));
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
                              appLocalization.addToPlaylist,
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
                              appLocalization.share,
                              style:
                                  style.bold18!.copyWith(color: Colors.black),
                            ),
                            onPressed: () {
                              Share.share(
                                  appLocalization.songShareTemplates ?? "Song");
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ));
        });
  }
}
