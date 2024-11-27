import 'package:daiv/common_import.dart';
import 'package:daiv/utils/constants/assets_path.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';

class SpinnerWidget extends StatelessWidget {
  const SpinnerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    return Container(
      color: Colors.white,
      height: 200,
      child: Stack(
        children: [
          Positioned(
            right: 0,
            child: Container(
              height: 200,
              width: 300,
              decoration: const BoxDecoration(
                  // color: Colors.red,
                  image: DecorationImage(
                      image: AssetImage(AssetsPath.spin), fit: BoxFit.cover)),
            ),
          ),
          Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Spin and try your luck",
                    style: theme.extension<TextStyleThemeExtension>()?.medium20,
                  ),
                  Text(
                    "in Bhagya Chakra",
                    style: theme
                        .extension<TextStyleThemeExtension>()
                        ?.greyRegular10!
                        .copyWith(fontSize: 12),
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
