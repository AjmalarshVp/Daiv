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
      child: Container(
        margin: EdgeInsets.all(4),
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
