import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/constants/assets_path.dart';

class HomeScreenBannerWidget extends StatelessWidget {
  const HomeScreenBannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: size.width / 1.8,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                Text(
                  "Discover divine grace by Exploring Temple ",
                  style: theme
                      .extension<TextStyleThemeExtension>()
                      ?.medium20!
                      .copyWith(color: Colors.black,fontSize: 21),
                ),
              ],
            ),
          ),
        ),
        const Image(image: AssetImage(AssetsPath.homeBanner,))
      ],
    );
  }
}
