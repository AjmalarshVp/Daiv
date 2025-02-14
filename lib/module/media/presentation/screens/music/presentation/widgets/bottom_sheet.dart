import 'package:daiv/common_import.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/bloc/music_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

Future<bool?> showOptions({required BuildContext musicListCtx,
  VoidCallback? onAddToQueueTap,
  VoidCallback? onAddToFavouritesTap,
  VoidCallback? onAddToPlayListTap,
  VoidCallback? onRemoveFromPlayListTap,
  VoidCallback? onShareTap,
  bool showAddToQueue = false,
  bool isSharing = false,
  bool isFav = false,
  bool addToPlaylist = true, required MusicBloc musicBloc, required int songId}) {
  final appLocalizations = AppLocalizations.of(musicListCtx)!;
  return showModalBottomSheet<bool>(
    context: musicListCtx,
    builder: (context) =>
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 4.0,
                width: 50.0,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(5.0),
                ),
                margin: const EdgeInsets.only(bottom: 16.0),
              ),
              if (showAddToQueue)
                ListTile(
                  leading: CustomSvgIcons(
                    width: 24.0,
                    height: 24.0,
                    icon: SvgIcons.musicQueueIcon,
                  ),
                  title: Text(
                    appLocalizations.addToQueue,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    CustomSnackBar(
                        context: context,
                        message: appLocalizations.addedToQueue)
                        .showSuccess();

                    if (onAddToQueueTap != null) onAddToQueueTap();
                  },
                ),
              if (addToPlaylist)
                ListTile(
                  leading: CustomSvgIcons(
                    width: 24.0,
                    height: 24.0,
                    icon: SvgIcons.plusIcon,
                  ),
                  title: Text(appLocalizations.addToPlaylist),
                  onTap: () {
                    if (onAddToFavouritesTap != null) onAddToFavouritesTap();
                    Navigator.pop(context);
                  },
                ),
              if (!addToPlaylist)
                ListTile(
                  leading: CustomSvgIcons(
                    width: 24.0,
                    height: 24.0,
                    icon: SvgIcons.deleteIcon,
                  ),
                  title: Text(appLocalizations.removeFromPlaylist),
                  onTap: () {
                    Navigator.pop(context);
                    if (onRemoveFromPlayListTap !=
                        null) onRemoveFromPlayListTap();
                  },
                ),
              BlocProvider.value(
                value: musicBloc,
                child: BlocListener<MusicBloc, MusicState>(
                  listener: (ctx, state) {
                    if (state is SongLikedState) {
                      ctx.pop(state.data);
                      if (state.data) {
                        CustomSnackBar(
                            context: musicListCtx,
                            message: appLocalizations.addedToFavorites)
                            .showSuccess();
                      } else {
                        CustomSnackBar(
                            context: musicListCtx,
                            message: appLocalizations.removedFromFavorites)
                            .showSuccess();
                      }
                    } else if (state is SongLikeErrorState) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text(
                                "Failed to update favourite status: ${state.errorMessage}")),
                      );
                    }
                  },
                  child: ListTile(
                    leading: CustomSvgIcons(
                      width: 24.0,
                      height: 24.0,
                      icon: !isFav ? SvgIcons.heart : SvgIcons.filledFav,
                    ),
                    title: isFav
                        ? Text(appLocalizations.removeFromFav)
                        : Text(appLocalizations.addToFav),
                    onTap: () {
                      musicBloc.add(LikeUnlikeMusic(songId: songId));
                    },
                  ),
                ),
              ),
              ListTile(
                leading: CustomSvgIcons(
                  width: 24.0,
                  height: 24.0,
                  icon: SvgIcons.shareIcon,
                ),
                title: Text(appLocalizations.share),
                onTap: () => onShareTap?.call(),
              ),
            ],
          ),
        ),
  );
}
