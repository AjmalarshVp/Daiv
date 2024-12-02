import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';

class HomeScreenBannerWidget extends StatelessWidget {
  const HomeScreenBannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    return Container(
      height: 220,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 110,
                  width: size.width / 1.9,
                  child: Column(
                    children: [
                      Text(
                        "Discover divine grace by Exploring Temple ",
                        style: theme
                            .extension<TextStyleThemeExtension>()
                            ?.medium20!
                            .copyWith(color: Colors.black, fontSize: 21),
                      ),
                    ],
                  ),
                ),
                CommonElevatedButton(
                  shadow: true,
                  label: "Explore Now",
                  width: 100,
                  height: 42,
                  labelTStyle: TextStyle(color: Colors.white, fontSize: 12),
                )
              ],
            ),
          ),
          const Expanded(
            child: Image(
                image: AssetImage(
              AssetsPath.homeBanner,
            )),
          )
        ],
      ),
    );
  }
}
