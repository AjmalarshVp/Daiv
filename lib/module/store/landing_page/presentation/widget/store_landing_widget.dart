import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../../utils/constants/assets_path.dart';

class StoreLandingWidget2 extends StatelessWidget {
  final String imagePath;
  final String categoryText;
  final bool isPujari;
  final void Function() onCategorySelected;

  const StoreLandingWidget2(
      {super.key,
      required this.imagePath,
      required this.categoryText,
      required this.onCategorySelected,
      required this.isPujari});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onCategorySelected.call();
      },
      child: Container(
        width: MediaQuery.of(context).size.width / 2 - 40.w,
        height: 70.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            9.wGap,
            Container(
              // color: Colors.grey,
              child: Image.asset(
                imagePath,
                width: 45.w,
                height: 40.w,
                fit: BoxFit.fill,
              ),
            ),
            isPujari ? 0.wGap : 10.wGap,
            SizedBox(
              child: Text(
                categoryText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                    fontFamily: "Monarco"),
                // overflow: TextOverflow.fade, // Ensures that the text doesn't overflow
                maxLines: 1,
              ),
            ),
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
                            image: AssetImage('assets/png/flower.png'),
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
                                      ).createShader(
                                          Rect.fromLTWH(0, 0, 100, 20)),
                                  ),
                                ),
                              ),
                              8.hGap,
                              Text(
                                '"Blessings, Peace,\n and Prosperity in\n Every Purchase."',
                                style: style.bold16,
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
            width: 93.w,
            height: 70.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            gradient: const LinearGradient(
              colors: [
                Color(0xffAE6F29),
                Color(0xffF2CF66),
                Color(0xffFFEAAE),
                Color(0xffCD9738)
              ],
              begin: Alignment.topLeft,
            ),
            color: const Color(0xffE6E6E6),
          ),
          child: Container(
            margin: const EdgeInsets.all(2.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),

              // gradient: isSelected
              //     ?  LinearGradient(
              //         colors: [
              //           // Color(0xffFFE498).withOpacity(0.8),
              //           // Color(0xffF4BC42).withOpacity(0.8),
              //           // Color(0xffCD9738).withOpacity(0.8),
              //           // Color(0xffFFEAAE),
              //           // Color(0xffCD9738)
              //         ],
              //         begin: Alignment.topCenter,
              //       )
              //     : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                14.hGap,
                Image.asset(
                  imagePath,
                  width: 60.w,
                  height: 30.w,
                  fit: BoxFit.cover,
                  errorBuilder: (context, _, __) {
                    return SizedBox(
                      width: 30.w,
                      height: 30.w,
                    );
                  },
                ),
                SizedBox(
                  width: 86.w,
                  child: Text(
                    categoryText,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                    // overflow: TextOverflow.fade, // Ensures that the text doesn't overflow
                    maxLines: 1,
                  ),
                ),
                // 9.hGap,
              ],
            ),
          ),
        )

        // Container(
        //   width: MediaQuery.of(context).size.width / 2 - 40.w,
        //   height: 70.h,
        //   decoration: BoxDecoration(
        //     color: Colors.white,
        //     borderRadius: BorderRadius.circular(8),
        //   ),
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.center,
        //     crossAxisAlignment: CrossAxisAlignment.center,
        //     children: [
        //       // 9.hGap,
        //       Image.asset(
        //         imagePath,
        //         // width: 50.w,
        //         // height: 50.w,
        //         fit: BoxFit.fill,
        //       ),
        //       7.wGap,
        //       SizedBox(
        //         child: Text(
        //           categoryText,
        //           textAlign: TextAlign.center,
        //           style: const TextStyle(
        //             fontSize: 14,
        //             color: Colors.black,
        //             fontWeight: FontWeight.w500,
        //           ),
        //           // overflow: TextOverflow.fade, // Ensures that the text doesn't overflow
        //           maxLines: 1,
        //         ),
        //       ),
        //     ],
        //   ),
        // ),
        );
  }
}

// class StoreCardDiolog extends StatelessWidget {
//   const StoreCardDiolog({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     return Padding(
//       padding: const EdgeInsets.all(8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           12.hGap,
//           SizedBox(
//             height: 226.h,
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(12),
//                 gradient: const LinearGradient(
//                   colors: [
//                     Color(0xFFAE6F29),
//                     Color(0xFFF2CF66),
//                     Color(0xFFFFEAAE),
//                     Color(0xFFCD9738),
//                   ],
//                 ),
//               ),
//               child: Container(
//                 margin: EdgeInsets.all(2),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   image: const DecorationImage(
//                     image: AssetImage('assets/png/bg_new.png'),
//                     fit: BoxFit.contain,
//                   ),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Stack(
//                   children: [
//                     Positioned(
//                       top: -28,
//                       left: -0.9,
//                       child: Container(
//                         width: 429.w,
//                         height: 116.h,
//                         decoration: const BoxDecoration(
//                           image: DecorationImage(
//                             image: AssetImage('assets/png/flower.png'),
//                             fit: BoxFit.contain,
//                           ),
//                         ),
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(
//                         vertical: 0,
//                         horizontal: 16,
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               ElevatedButton(
//                                 onPressed: () {
//                                   // Button action
//                                 },
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.black,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(4),
//                                   ),
//                                 ),
//                                 child: Text(
//                                   'Coming soon',
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                     foreground: Paint()
//                                       ..shader = const LinearGradient(
//                                         colors: [
//                                           Color(0xFFAE6F29),
//                                           Color(0xFFF2CF66),
//                                           Color(0xFFFFEAAE),
//                                           Color(0xFFCD9738),
//                                         ],
//                                         begin: Alignment.topLeft,
//                                         end: Alignment.bottomRight,
//                                       ).createShader(
//                                           Rect.fromLTWH(0, 0, 100, 20)),
//                                   ),
//                                 ),
//                               ),
//                               8.hGap,
//                               Text(
//                                 '"Blessings, Peace,\n and Prosperity in\n Every Purchase."',
//                                 style: style.bold16,
//                               ),
//                             ],
//                           ),
//                           Container(
//                             width: 160,
//                             child: Stack(
//                               children: [
//                                 Positioned(
//                                   left: 222,
//                                   top: 117,
//                                   child: Image.asset(
//                                     'assets/png/store_image2.png',
//                                     width: 50.w,
//                                     height: 50.h,
//                                     fit: BoxFit.contain,
//                                   ),
//                                 ),
//                                 Positioned(
//                                   left: 32,
//                                   top: 138,
//                                   child: Image.asset(
//                                     'assets/png/store_image2.png',
//                                     width: 55,
//                                     height: 55,
//                                     fit: BoxFit.contain,
//                                   ),
//                                 ),
//                                 Positioned(
//                                   left: 86,
//                                   top: 118,
//                                   child: Image.asset(
//                                     AssetsPath.store_image3,
//                                     width: 66.w,
//                                     height: 62.h,
//                                     fit: BoxFit.contain,
//                                   ),
//                                 ),
//                                 Positioned(
//                                   left: 10,
//                                   top: 45,
//                                   child: Image.asset(
//                                     AssetsPath.store_image1,
//                                     width: 120,
//                                     height: 120,
//                                     fit: BoxFit.contain,
//                                   ),
//                                 ),
//                                 Positioned(
//                                   left: -1,
//                                   top: 178,
//                                   child: Image.asset(
//                                     AssetsPath.store_image4,
//                                     // 'assets/png/store_image2.png',
//                                     width: 85.w,
//                                     height: 53.h,
//                                     fit: BoxFit.contain,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
