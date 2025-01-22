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

          return DecoratedBox(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 0,
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
              gradient: theme.extension<CustomCardTheme>()!.gameCardGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Container(
              width: cardWidth,
              margin: const EdgeInsets.all(1),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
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
                            style: style.bold12,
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
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
