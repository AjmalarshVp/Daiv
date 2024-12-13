import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/constants/assets_path.dart';

class NotificationCardS extends StatelessWidget {
  const NotificationCardS({
    super.key,
    required this.onPressed,
    required this.mudras,
  });

  final VoidCallback onPressed;
  final int mudras;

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
          gradient: theme.extension<CustomCardTheme>()!.gameCardGradient,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          margin: const EdgeInsets.only(
            top: 1,
            left: 1,
            bottom: 1,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            // width: 140.h,
            // height: 90.w,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              // gradient: RadialGradient(
              //   colors: [
              //     const Color(0xffF3F1EB).withOpacity(0.100),
              //     const Color(0xff67687C).withOpacity(0.100),
              //   ],
              //   stops: const [0, 100],
              // ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Use AssetsPath for the image

                    TextWidget(
                      textContent: "Title",
                      tStyle: style.extraBold18!.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    10.hGap,
                    TextWidget(
                      textContent: "Time stamp",
                      tStyle: style.regular11!.copyWith(
                        color: Colors.grey.shade500,
                      ),
                    ),
                    15.hGap,
            Text(
              "Description: You and your partner will have a great day as the moon's position is right below the numon stars",
              style: style.regular11!.copyWith(color: Colors.black),
              textAlign: TextAlign.start,
              softWrap: true,
              maxLines: null,
              overflow: TextOverflow.visible,
            ),



                    15.hGap,

                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero, // Remove default padding
                        alignment:
                            Alignment.centerLeft, // Align text to the left
                      ),
                      child: Container(
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: Color(0xffAE6F29),
                              width: 1.0, // Thickness of underline
                            ),
                          ),
                        ),
                        padding: const EdgeInsets.only(
                            bottom: 2), // Space between text and underline
                        child: TextWidget(
                          textContent: "Text Button",
                          tStyle: style.regular14!.copyWith(
                              color: Color(0xffAE6F29),
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),

                20.wGap,

                Image.asset(
                  AssetsPath.mudraTopCoin, // Reference AssetsPath constant
                  height: 100,
                  width: 100,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
