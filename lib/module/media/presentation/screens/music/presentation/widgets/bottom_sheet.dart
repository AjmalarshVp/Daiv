import 'package:daiv/common_import.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:share_plus/share_plus.dart';




void showOptions({
  required BuildContext context,
  VoidCallback? onAddToQueueTap,
  VoidCallback? onAddToFavouritesTap,
  VoidCallback? onAddToPlayListTap,
  VoidCallback? onShareTap,
  bool showAddToQueue = false,
  bool isSharing = false,

}) {
  showModalBottomSheet(
    context: context,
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
              title: const Text('Add to Queue'),
              onTap: () {
                if (onAddToQueueTap != null) onAddToQueueTap();
              },
            ),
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
          ListTile(
            leading: CustomSvgIcons(
              width: 24.0,
              height: 24.0,
              icon: SvgIcons.heart,
            ),
            title: const Text('Add to Favourites'),
            onTap: () {
              Navigator.pop(context);
              if (onAddToFavouritesTap != null) onAddToFavouritesTap();
            },
          ),
          ListTile(
            leading: CustomSvgIcons(
              width: 24.0,
              height: 24.0,
              icon: SvgIcons.shareIcon,
            ),
            title: const Text('Share'),
            onTap: () async {
              if (!isSharing) {
                isSharing = true;
              await Share.share('share');
                isSharing = false;
              }
            }
          ),
        ],
      ),
    ),
  );
}