import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';

class FollowerCard extends StatelessWidget {
  final String imagePath; // Full image path (e.g., 'assets/images/profile.jpg')
  final String name; // Profile name
  final String status; // Follow or Unfollow
  final VoidCallback onButtonPressed; // Button action callback

  const FollowerCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.status,
    required this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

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
            // Name
            TextWidget(
              textContent: name.isNotEmpty?name:appLocalization.unavailable,
              tStyle: style.bold16!.copyWith(
                color: Colors.black,
              ),
            ),
          ],
        ),
        Container(
          width: 110,
          decoration: BoxDecoration(
            // Apply gradient only for 'Follow' status
            gradient: null, // No gradient for 'Unfollow'
            borderRadius: BorderRadius.circular(8),
          ),
          child: ElevatedButton(
            onPressed: onButtonPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              shadowColor: Colors.transparent, // No shadow
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(
                  color: status == 'Follow'
                      ? const Color(0xFFCD9738)
                      : Colors.transparent,
                  width: 2.0, // Increased border width
                ),
              ),
            ),
            child: TextWidget(
              textContent: status == 'Follow' ? 'Follow' : 'Remove',
              tStyle: style.medium16!.copyWith(
                color: status == 'Follow' ? Colors.black : Colors.black,
              ),
            ),
          ),
        )
      ],
    );
  }
}
