import 'package:flutter/material.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';

import '../../../../utils/constants/assets_path.dart';

class MyPost extends StatelessWidget {
  final VoidCallback onPressed;
  final String imagePath; // Accepting the image path as a parameter

  const MyPost({
    Key? key,
    required this.onPressed,
    required this.imagePath, // Accept image path as a parameter
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return GestureDetector(
      onTap: onPressed,
      child: DecoratedBox(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 0,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          // margin: const EdgeInsets.only(
          //   top: 1,
          //   left: 1,
          //   bottom: 1,
          // ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Container(
            height: 230, // Increased height
            width: 130,  // Increased width
            // padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(
              imagePath, // Reference image path passed as a parameter
              height: 100,  // Increased image height
              width: 100,   // Increased image width
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}

