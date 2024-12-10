import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';



PreferredSizeWidget commonAppBar(String title, VoidCallback onBackPressed) {
  return AppBar(
    leading: IconButton(
      icon: const Icon(Icons.arrow_back_ios),
      onPressed: onBackPressed, // Handle the back button press
    ),
    title: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const Spacer(),
        Row(
          children: [
            SvgPicture.asset(
              SvgIcons.searchIcon,
            ),
            const SizedBox(width: 15),
            SvgPicture.asset(
              SvgIcons.notification,
            ),
            const SizedBox(width: 15),
            SvgPicture.asset(
              SvgIcons.heart,
            ),
          ],
        ),
      ],
    ),
  );
}
