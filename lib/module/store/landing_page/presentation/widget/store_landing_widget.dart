import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../../utils/constants/assets_path.dart';

class StoreLandingWidget extends StatelessWidget {
  final String imagePath;
  final String categoryText;
  final void Function() onCategorySelected;

  const StoreLandingWidget({
    super.key,
    required this.imagePath,
    required this.categoryText,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onCategorySelected.call();
      },
      child: Container(
        width: 90.w,
        height: 80.h,
        decoration: BoxDecoration(
          color: const Color(0xFFE6E6E6),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            9.hGap,
            Image.asset(
              imagePath,
              width: 30.w,
              height: 30.w,
              fit: BoxFit.contain,
            ),
            5.hGap,
            SizedBox(
              width: 86.w,
              child: Text(
                categoryText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
                // overflow: TextOverflow.fade, // Ensures that the text doesn't overflow
                maxLines: 1,
              ),
            ),
            9.hGap,
          ],
        ),
      ),
    );
  }
}






class StoreCardDiolog extends StatelessWidget {
  const StoreCardDiolog({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          12.hGap,
          SizedBox(
            height: 226.h,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFAE6F29),
                    Color(0xFFF2CF66),
                    Color(0xFFFFEAAE),
                    Color(0xFFCD9738),
                  ],

                ),
              ),
              child: Container(
                margin: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: Colors.white,
                  image: const DecorationImage(
                    image: AssetImage('assets/png/bg_new.png'),
                    fit: BoxFit.contain,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: -28,
                      left: -0.9,
                      child: Container(
                        width: 429.w,
                        height: 116.h,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                                'assets/png/flower.png'),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 0,
                        horizontal: 16,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  // Button action
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                child: Text(
                                  'Coming soon',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    foreground: Paint()
                                      ..shader = const LinearGradient(
                                        colors: [
                                          Color(0xFFAE6F29),
                                          Color(0xFFF2CF66),
                                          Color(0xFFFFEAAE),
                                          Color(0xFFCD9738),
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0, 0, 100, 20)),
                                  ),
                                ),
                              ),
                              SizedBox(height: 8),
                              const Text(
                                'Blessings, Peace,\n and Prosperity in\n Every Purchase.',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            width: 160,
                            child: Stack(
                              children: [
                                Positioned(
                                  left: 222,
                                  top: 117,
                                  child: Image.asset(
                                    'assets/png/store_image2.png',
                                    width: 50.w,
                                    height: 50.h,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                Positioned(
                                  left: 32,
                                  top: 138,
                                  child: Image.asset(
                                    'assets/png/store_image2.png',
                                    width: 55,
                                    height: 55,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                Positioned(
                                  left: 86,
                                  top: 118,
                                  child: Image.asset(
                                    AssetsPath.store_image3,
                                    width: 66.w,
                                    height: 62.h,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                Positioned(
                                  left: 10,
                                  top: 45,
                                  child: Image.asset(
                                    AssetsPath.store_image1,
                                    width: 120,
                                    height: 120,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                Positioned(
                                  left: -1,
                                  top: 178,
                                  child: Image.asset(
                                    AssetsPath.store_image4,
                                    // 'assets/png/store_image2.png',
                                    width: 85.w,
                                    height: 53.h,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ],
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
        ],
      ),
    );
  }
}
