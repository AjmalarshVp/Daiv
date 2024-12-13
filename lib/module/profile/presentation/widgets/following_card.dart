import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';

class FollowingCards extends StatelessWidget {
  final String imagePath; // Full image path (e.g., 'assets/images/profile.jpg')
  final String name; // Profile name
  final String status; // Follow or Unfollow
  final VoidCallback onButtonPressed; // Button action callback

  const FollowingCards({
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
      // margin: const EdgeInsets.all(10.0),
      // padding: const EdgeInsets.all(12.0),
      // decoration: BoxDecoration(
      //   gradient: const LinearGradient(
      //     colors: [Color(0xffCD9738), Color(0xff141317)], // Gradient background
      //   ),
      //   borderRadius: BorderRadius.circular(12),
      // ),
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
                gradient: status == 'Follow'
                    ? const LinearGradient(
                        colors: [
                          Color(0xffCD9738),
                          Color(0xffCD9738),
                          Color(0xffCD9738),
                          Color(0xff141317)
                        ], // Gradient background
                      )
                    : null, // No gradient for Unfollow
                borderRadius: BorderRadius.circular(8),
              ),
              child: ElevatedButton(
                  onPressed: onButtonPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: status == 'Follow'
                        ? Colors.transparent // Transparent for the gradient
                        : Colors.white, // White for Unfollow
                    shadowColor: Colors.transparent, // No shadow
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: status == 'Follow'
                          ? BorderSide.none // No border for Follow
                          : const BorderSide(
                              color: Color(
                                  0xffCD9738), // Border color for Unfollow
                              width: 2.0,
                            ),
                    ),
                  ),
                  child: TextWidget(
                    textContent: status == 'Follow' ? 'Follow' : 'Unfollow',
                    tStyle: style.medium14!.copyWith(
                      color: status == 'Follow' ? Colors.white : Colors.black,
// White text for 'Follow', black for 'Remove'
                    ),
                  )))
        ],
      ),
    );
  }
}
