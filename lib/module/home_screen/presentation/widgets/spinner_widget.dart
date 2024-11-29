import 'package:daiv/common_import.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';

class SpinnerWidget extends StatelessWidget {
  const SpinnerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            border: Border.all(
              color: const Color(0xffAE6F29).withOpacity(0.5),
            )),
        height: 140,
        child: Stack(
          children: [
            Positioned(
              right: 20,
              child: Container(
                height: 150,
                width: 220,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(AssetsPath.spin), fit: BoxFit.cover)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Spin and try your luck",
                        style: theme
                            .extension<TextStyleThemeExtension>()
                            ?.medium20,
                      ),
                      Text(
                        "in Bhagya Chakra",
                        style: theme
                            .extension<TextStyleThemeExtension>()
                            ?.greyRegular10!
                            .copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                  CommonElevatedButton(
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
    );
  }
}
