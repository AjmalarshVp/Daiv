import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/constants/assets_path.dart';


class MusicList extends StatelessWidget {

  final List<Map<String, String>> musicList = List.generate(
    10,
        (index) => {
      'musicName': 'Shiva Parvathi Bhajan',
      'artistName': 'Ashvika Singh',
          'image':'assets/png/music.png'
    },
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
        itemCount: musicList.length,
        itemBuilder: (context, index) {
          final music = musicList[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 0.1, horizontal: 16.0),
            child: ListTile(
              contentPadding: EdgeInsets.all(8),
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Image.asset(
                  music['image']!,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                music['musicName']!,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                music['artistName']!,
                style: TextStyle(
                  fontSize: 14,
                ),
              ),
              trailing: IconButton(
                icon: Icon(Icons.more_vert),
                onPressed: () {
                  _showOptions(context);
                },
              ),
            ),
          );
        },
      ),
    );
  }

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
              margin: EdgeInsets.only(bottom: 16.0),
            ),
            ListTile(
              leading: CustomSvgIcons(

                width: 24.0,
                height: 24.0,
                icon: SvgIcons.musicQueueIcon,
              ),
              title: Text('Add to Queue'),
              onTap: () {
                Navigator.pop(context);

              },
            ),
            ListTile(
              leading: CustomSvgIcons(
                width: 24.0,
                height: 24.0,
                icon:SvgIcons.heart
              ),
              title: Text('Add to Favourites'),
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

}
