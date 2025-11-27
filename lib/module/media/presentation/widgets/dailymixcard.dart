import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class DailyMixButtonCard extends StatefulWidget {
  const DailyMixButtonCard({
    super.key,
    required this.onPressed,
    required this.songname,
    required this.artist,
    required this.thumbnail,
  });

  final VoidCallback onPressed;
  final String songname;
  final String artist;
  final String thumbnail;

  @override
  State<DailyMixButtonCard> createState() => _DailyMixButtonCardState();
}

class _DailyMixButtonCardState extends State<DailyMixButtonCard> {
  bool isPlaying = false; // Initialize as false

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme
        .extension<TextStyleThemeExtension>()!; // Access custom text styles

    return GestureDetector(
      onTap: () {
        setState(() {
          isPlaying = !isPlaying; // Toggle isPlaying when tapped
        });
        widget.onPressed();
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Calculate the width based on the available space
          double cardWidth = constraints.maxWidth;

          return Container(
            width: cardWidth,
            margin: const EdgeInsets.all(1),
            decoration: BoxDecoration(
              color: Colors.white54,
              // gradient: LinearGradient(
              //   colors: [ Colors.white.withOpacity(0.6),  Colors.white.withOpacity(0.1)], // Your gradient colors// Ending point
              // ),
              // color: Colors.white.withOpacity(0.6),
              border: Border.all(width: 1,color: Colors.white.withOpacity(0.5)),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1), // shadow color
                  spreadRadius: 1,                      // how far the shadow spreads
                  blurRadius: 10,                       // how blurry the shadow is
                  offset: Offset(0, 4),             // position of the shadow (x, y)
                ),
              ],
            ),
            child: Container(
              width: cardWidth,
              padding: const EdgeInsets.all(4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Thumbnail Image
                  Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        widget.thumbnail,
                        height: 50,
                        width: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  // Song name and artist
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Song name with overflow handling
                      SizedBox(
                        width: cardWidth -
                            100, // Adjusting based on available space
                        child: Text(
                          widget.songname,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: style.bold12!.copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      5.hGap,
                      SizedBox(
                        width: cardWidth -
                            100, // Adjusting based on available space
                        child: Text(
                          widget.artist,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: style.regular11Gray!.copyWith(
                            color: const Color(0xFF67687C),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
