import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';

class FollowingCards extends StatelessWidget {
  final String imagePath;
  final String name;
  final String status;
  final VoidCallback onButtonPressed;

  const FollowingCards({
    super.key,
    required this.imagePath,
    required this.name,
    required this.status,
    required this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage(imagePath),
              onBackgroundImageError: (_, __) =>
                  const Icon(Icons.error), // Fallback for image errors
            ),
            20.wGap,
            TextWidget(
              textContent: name,
              tStyle: style.bold16!.copyWith(
                color: Colors.black,
              ),
            ),
          ],
        ),
        Container(
          width: 110,
          decoration: BoxDecoration(
            gradient: null,
            borderRadius: BorderRadius.circular(8),
          ),
          child: ElevatedButton(
            onPressed: onButtonPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white, // White for Unfollow
              shadowColor: Colors.transparent, // No shadow
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: status == 'Follow'
                    ? BorderSide.none // No border for Follow
                    : const BorderSide(
                        color: Color(0xffCD9738), // Border color for Unfollow
                        width: 2.0,
                      ),
              ),
            ),
            child: TextWidget(
              textContent: status == 'Follow' ? 'Follow' : 'Unfollow',
              tStyle: style.medium14!.copyWith(
                color: Colors.black,
                // White text for 'Follow', black for 'Remove'
              ),
            ),
          ),
        ),
      ],
    );
  }
}
