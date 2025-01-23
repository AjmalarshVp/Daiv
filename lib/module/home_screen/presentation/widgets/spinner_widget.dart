import 'package:daiv/common_import.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';

class SpinnerWidget extends StatelessWidget {
  const SpinnerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    return GestureDetector(
      onTap: () {
        context.push(Routes.spinningScreen);
      },
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            border: Border.all(
              color: const Color(0xffAE6F29).withOpacity(0.5),
            ),
          ),
          height: 130,
          child: Stack(
            children: [
              Positioned(
                right: 20,
                child: Container(
                  height: 150,
                  width: 220,
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(AssetsPath.spin),
                          fit: BoxFit.cover)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        5.hGap,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  color: const Color(0xffE6E6E6),
                                  borderRadius: BorderRadius.circular(8)),
                              height: 30,
                              width: 120,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 5),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/svg/image 2866-4.png",
                                      height: 20,
                                      width: 20,
                                    ),
                                    Text(
                                      "Bhagya Chakra",
                                      style: theme
                                          .extension<TextStyleThemeExtension>()
                                          ?.medium12,
                                    )
                                  ],
                                ),
                              ),
                            ),
                            10.hGap,
                            SizedBox(
                              width: size.width / 1.9,
                              child: Text(
                                '"Your lucky spin is just a click away!"',
                                style: theme
                                    .extension<TextStyleThemeExtension>()
                                    ?.medium18,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    CommonElevatedButton(
                      onPressed: () {
                        // context.push(Routes.spinningScreen);
                      },
                      shadow: true,
                      label: "Spin Now",
                      width: 90,
                      height: 42,
                      labelTStyle:
                          const TextStyle(color: Colors.white, fontSize: 12),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
