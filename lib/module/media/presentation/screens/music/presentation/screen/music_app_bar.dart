import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../widgets/music_list.dart';
// import 'music_list.dart'; // Import the MusicList widget

class MusicAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MusicAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Popular Artist',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
        actions: [
          SvgPicture.asset(
            SvgIcons.searchIcon,
            color: Colors.black,
            width: 20.0,  // Adjust width for size
            height: 20.0, // Adjust height for size
          ),
          SizedBox(width: 15), // Add space between icons
          SvgPicture.asset(
            SvgIcons.notificationIcon,
            color: Colors.black,
            width: 20.0,  // Adjust width for size
            height: 20.0, // Adjust height for size
          ),
          SizedBox(width: 15), // Add space between icons
          SvgPicture.asset(
            SvgIcons.heart,
            color: Colors.black,
            width: 20.0,  // Adjust width for size
            height: 20.0, // Adjust height for size
          ),
        ],
      ),


        body: MusicList(), // Add the MusicList widget here
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
