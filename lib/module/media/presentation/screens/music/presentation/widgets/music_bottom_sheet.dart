import 'package:daiv/common_import.dart';
import 'package:flutter_svg/svg.dart';

void showOptions(BuildContext context) {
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
            margin: EdgeInsets.only(bottom: 16.0),
          ),
          ListTile(
            leading: SvgPicture.asset(
              'assets/svg/queue.svg',
              width: 24.0,
              height: 24.0,
            ),
            title: Text('Add to Queue'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: SvgPicture.asset(
              'assets/svg/heart.svg',
              width: 24.0,
              height: 24.0,
            ),
            title: Text('Add to Favourites'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: SvgPicture.asset(
              'assets/svg/share_icon.svg',
              width: 24.0,
              height: 24.0,
            ),
            title: Text('Share'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    ),
  );
}
