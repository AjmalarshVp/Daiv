import 'package:daiv/common_import.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

void showOptions(
    {required BuildContext musicListCtx,
    VoidCallback? onAddToQueueTap,
    VoidCallback? onAddToFavouritesTap,
    VoidCallback? onAddToPlayListTap,
    VoidCallback? onRemoveFromPlayListTap,
    VoidCallback? onShareTap,
    bool showAddToQueue = false,
    bool isSharing = false,
    bool isFav = false,
    bool addToPlaylist = true}) {
  final appLocalizations = AppLocalizations.of(musicListCtx)!;
  showModalBottomSheet(
    context: musicListCtx,
    builder: (context) => Padding(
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
                Navigator.pop(context);
                if (onAddToPlayListTap != null) onAddToPlayListTap();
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
                if (onRemoveFromPlayListTap != null) onRemoveFromPlayListTap();
              },
            ),
          ListTile(
            leading: CustomSvgIcons(
              width: 24.0,
              height: 24.0,
              icon: !isFav ? SvgIcons.heart : SvgIcons.filledFav,
            ),
            title: isFav
                ? Text(appLocalizations.removeFromFav)
                : Text(appLocalizations.addToFav),
            onTap: () {
              if (onAddToFavouritesTap != null) onAddToFavouritesTap();
              context.pop();
            },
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
