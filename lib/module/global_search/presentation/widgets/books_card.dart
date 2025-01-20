import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/common_border.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/constants/assets_path.dart';

class BooksCard extends StatefulWidget {
  const BooksCard({super.key});

  @override
  _BooksCardState createState() => _BooksCardState();
}

class _BooksCardState extends State<BooksCard> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidget(
              textContent: 'Book',
              tStyle: style.bold16!,
            ),
            // TextWidget(
            //   textContent: 'See More',
            //   tStyle: style.medium14!.copyWith(
            //     color: const Color(0xff8C5E26),
            //     decoration: TextDecoration.underline,
            //     decorationColor: const Color(0xff8C5E26),
            //   ),
            // ),
          ],
        ),
        10.wGap,
        SizedBox(
          height: 100.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 2,
            itemBuilder: (context, index) {
              return Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8), // Add spacing between items
                  child: CustomPaint(
                    painter: GradientBorderPainter(),
                    child: Container(
                      width: 251.w,
                      height: 126.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.asset(
                              AssetsPath.sacred, // Update dynamically if needed
                              width: 120.w,
                              height: 120.h,
                              fit: BoxFit.contain,
                            ),
                          ),
                           Padding(
                            padding: EdgeInsets.all(18.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Ramayan', // Update dynamically using `index`
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                4.wGap,
                                Text(
                                  'Vyasa',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
