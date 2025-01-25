import 'package:daiv/common_import.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';

void showOptions(
    {required BuildContext context,
    VoidCallback? onAddToQueueTap,
    VoidCallback? onAddToFavouritesTap,
    VoidCallback? onAddToPlayListTap,
    VoidCallback? onShareTap,
    bool showAddToQueue = false,
    bool isSharing = false,
    bool isFav = false}) {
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
              title: const Text(
                'Add to Queue',
              ),
              onTap: () {
                Navigator.pop(context);
                // Show "Added to Queue" text with an SVG icon
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.white,
                    content: Container(
                      height: 70,
                      padding: const EdgeInsets.all(10),
                      color: Colors.white,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomSvgIcons(
                            width: 24.0,
                            height: 24.0,
                            icon: SvgIcons.checkicon,
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'Added to Queue',
                            style: TextStyle(
                              fontSize: 16.0,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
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
              icon: !isFav ? SvgIcons.heart : SvgIcons.filledFav,
            ),
            title: const Text('Add to Favourites'),
            onTap: () {
              Navigator.pop(context);
              if (onAddToFavouritesTap != null) onAddToFavouritesTap();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.white,
                  content: Container(
                    height: 70,
                    padding: const EdgeInsets.all(10),
                    color: Colors.white,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomSvgIcons(
                          width: 24.0,
                          height: 24.0,
                          icon: SvgIcons.checkicon,
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'Added to Favourites',
                          style: TextStyle(
                            fontSize: 16.0,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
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
