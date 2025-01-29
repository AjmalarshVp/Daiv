import 'package:daiv/common_import.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:go_router/go_router.dart';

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
              title: const Text(
                'Add to Queue',
              ),
              onTap: () {
                Navigator.pop(context);
                CustomSnackBar(context: context, message: 'Added to Queue')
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
              title: const Text('Add to Playlist'),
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
              title: const Text('Remove from Playlist'),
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
                ? const Text('Remove from Favourites')
                : const Text('Add to Favourites'),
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
            title: const Text('Share'),
            onTap: () => onShareTap?.call(),
          ),
        ],
      ),
    ),
  );
}
