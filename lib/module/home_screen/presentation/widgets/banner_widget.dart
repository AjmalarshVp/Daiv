import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';

class HomeScreenBannerWidget extends StatelessWidget {
  const HomeScreenBannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    return Stack(
      children: [
        SizedBox(
          height: 195,
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 90,
                      width: size.width / 1.5,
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
                      onPressed: () {
                        context.push(Routes.sevaListScreen);
                      },
                      shadow: true,
                      label: "Explore seva booking",
                      width: 145.w,
                      height: 35.h,
                      labelTStyle:
                          const TextStyle(color: Colors.white, fontSize: 12),
                    )
                  ],
                ),
              ),
              // Expanded(
              //   child:

              // Image(
              //     image: AssetImage(
              //   AssetsPath.homeBanner,
              // )),
              // )
            ],
          ),
        ),
        Positioned(
            right: 0,
            top: 30,
            child: Image.asset(
              AssetsPath.homeBanner,
              height: 160,
            ))
      ],
    );
  }
}
