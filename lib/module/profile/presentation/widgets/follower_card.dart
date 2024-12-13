import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';

class FollowerCard extends StatelessWidget {
  final String imagePath; // Full image path (e.g., 'assets/images/profile.jpg')
  final String name; // Profile name
  final String status; // Follow or Unfollow
  final VoidCallback onButtonPressed; // Button action callback

  const FollowerCard({
    Key? key,
    required this.imagePath,
    required this.name,
    required this.status,
    required this.onButtonPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Profile Info
          Row(
            children: [
              // Profile Image
              CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage(imagePath),
                onBackgroundImageError: (_, __) =>
                    const Icon(Icons.error), // Fallback for image errors
              ),
              20.wGap,
              // Name
              TextWidget(
                textContent: name,
                tStyle: style.bold16!.copyWith(
                  color: Colors.black,
                ),
              ),

            ],
          ),
          // Follow/Unfollow Button
          Container(
            width: 140,
            height: 50,
            decoration: BoxDecoration(
              // Apply gradient only for 'Follow' status
              gradient: status == 'Follow'
                  ? const LinearGradient(
                      colors: [
                        Color(0xffCD9738),
                        Color(0xffCD9738),
                        Color(0xffCD9738),
                        Color(0xff141317)
                      ], // Gradient background for 'Follow'
                    )
                  : null, // No gradient for 'Unfollow'
              borderRadius: BorderRadius.circular(8),
            ),
            child: ElevatedButton(
              onPressed: onButtonPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.white, // White background for the button
                shadowColor: Colors.transparent, // No shadow
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(
                    color: status == 'Follow'
                        ? Color(0xffCD9738)
                        : Colors
                            .transparent, // Border color for 'Follow', no border for 'Remove'
                    width: 2.0, // Increased border width
                  ),
                ),
              ),
              child: TextWidget(
                textContent: status == 'Follow' ? 'Follow' : 'Remove',
                tStyle: style.medium16!.copyWith(
                  color: status == 'Follow'
                      ? Colors.black
                      : Colors
                          .black, // White text for 'Follow', black for 'Remove'
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
