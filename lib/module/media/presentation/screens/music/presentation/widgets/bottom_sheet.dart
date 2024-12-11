import 'package:daiv/common_import.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';

void _showOptions(BuildContext context) {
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
          ListTile(
            leading: CustomSvgIcons(
              width: 24.0,
              height: 24.0,
              icon: SvgIcons.musicQueueIcon,
            ),
            title: const Text('Add to Queue'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading:
                CustomSvgIcons(width: 24.0, height: 24.0, icon: SvgIcons.heart),
            title: const Text('Add to Favourites'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: CustomSvgIcons(
              width: 24.0,
              height: 24.0,
              icon: SvgIcons.shareIcon,
            ),
            title: const Text('Share'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    ),
  );
}
