import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class JumbleLandingScreen extends StatelessWidget {
  const JumbleLandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: appLocalization.jumbleWords),
      body: Container(
        // decoration: const BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage(
        //       AssetsPath.jumbleLandingBg,
        //     ),
        //     fit: BoxFit.fill,
        //   ),
        // ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  AssetsPath.jumbleLogo,
                ),
                42.hGap,
                TextWidget(
                  textContent: appLocalization.jumbleWords,
                  tStyle: style.bold28PrimaryColor!.copyWith(
                    color: Colors.black,
                  ),
                ),
                16.hGap,
                TextWidget(
                  textContent: '"${appLocalization.reArrangeTheVerse}"',
                  tStyle: style.semiBold16!.copyWith(
                    color: Colors.black,
                  ),
                ),
                24.hGap,
                CommonElevatedButton(
                  label: appLocalization.playNow,
                  onPressed: () {
                    context.push(Routes.jumbleLevelScreen);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
