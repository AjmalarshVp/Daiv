import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';


class PurohitCard extends StatelessWidget {
  const PurohitCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidget(
              textContent: 'Purohit',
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
        12.hGap,
        SizedBox(
          height: 226.h,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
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
                  // Top-Center Image
                  Positioned(
                    top: -28,
                    left: -0.9,
                    child: Container(
                      width: 429,
                      height: 116,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                              'assets/png/flower.png'), // Replace with the new image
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
                          height: 290,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/png/purohit_man.png'),
                              fit: BoxFit.contain,
                            ),
                            borderRadius: BorderRadius.circular(8),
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
    );
  }
}
