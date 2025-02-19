import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/presentation/screens/astro_landing_screen.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/constants/assets_path.dart';

class QuizDialogBox {
  static showFailureDialog(BuildContext context) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
            decoration: BoxDecoration(
                color: const Color(0xff878585),
                borderRadius: BorderRadius.circular(12)),
            height: 370.h,
            width: 250.w,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: CustomSvgIcons(
                    height: 30.h,
                    onTap: () => context.pop(),
                    icon: SvgIcons.closeCircleIcon,
                  ),
                ),
                TextWidget(
                  textContent: 'Oh no !',
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .bold28PrimaryColor!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                TextWidget(
                  textContent:
                      'Luck not in your favour, read your today’s Astro and try again tomorrow..',
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                10.hGap,
                Image.asset(
                  GifPath.sad,
                  height: 100.h,
                  width: 100.w,
                ),
                Spacer(),
                CommonElevatedButton(
                  width: 135.w,
                  label: 'Read Astro',
                  textColor: Colors.black,
                  bgColor: Colors.white,
                  onPressed: () {
                    context.pushReplacement(
                      Routes.astroLandingScreen,
                      extra: AstroPram(
                        isNotFromHome: true,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static showNiceJobDialog(BuildContext context) {
    final theme = Theme.of(context);
    final appLocalization = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
            decoration: BoxDecoration(
                color: const Color(0xff878585),
                borderRadius: BorderRadius.circular(12)),
            height: 370.h,
            width: 250.w,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: CustomSvgIcons(
                    height: 30.h,
                    onTap: () => context.pop(),
                    icon: SvgIcons.closeCircleIcon,
                  ),
                ),
                TextWidget(
                  textContent: appLocalization.niceJob,
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .bold28PrimaryColor!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                TextWidget(
                  textContent: appLocalization.tryAgain,
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                const Spacer(),
                TextWidget(
                  textContent: 'Oops! Not quite right this time. Don'
                      't worry, try again!',
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                CommonElevatedButton(
                  width: 135.w,
                  label: 'Read Astro',
                  bgColor: Colors.white,
                  textColor: Colors.black,
                  onPressed: () {
                    context.pushReplacement(
                      Routes.astroLandingScreen,
                      extra: AstroPram(
                        isNotFromHome: true,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static showWellPlayedDialog(BuildContext context) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
            decoration: BoxDecoration(
                color: const Color(0xff878585),
                borderRadius: BorderRadius.circular(12)),
            height: 370.h,
            width: 250.w,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: CustomSvgIcons(
                    height: 30.h,
                    onTap: () => context.pop(),
                    icon: SvgIcons.closeCircleIcon,
                  ),
                ),
                TextWidget(
                  textContent: 'Good try!',
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .bold28PrimaryColor!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                TextWidget(
                  textContent: 'Keep it up!!',
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                10.hGap,
                Image.asset(
                  GifPath.sad,
                  height: 100.h,
                  width: 100.w,
                ),
                const Spacer(),
                TextWidget(
                  textContent:
                      'Congratulations! Luck is in your favour today. ',
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                CommonElevatedButton(
                  width: 135.w,
                  label: 'Play Games',
                  bgColor: Colors.white,
                  textColor: Colors.black,
                  onPressed: () {
                    context.pop();
                    context.pop();
                    context.pushReplacement(Routes.gameLandingPage);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static showWohDialog(BuildContext context) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
            decoration: BoxDecoration(
                color: const Color(0xff878585),
                borderRadius: BorderRadius.circular(12)),
            height: 370.h,
            width: 250.w,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: CustomSvgIcons(
                    height: 30.h,
                    onTap: () => context.pop(),
                    icon: SvgIcons.closeCircleIcon,
                  ),
                ),
                TextWidget(
                  textContent: 'Wohooo!',
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .bold28PrimaryColor!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                TextWidget(
                  textContent: 'Earned 50 Coins !!',
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                SizedBox(height: 10),
                Image.asset(
                  GifPath.mudras,
                  height: 100,
                  width: 100,
                ),
                const Spacer(),
                TextWidget(
                  textContent:
                      'Congratulations! Luck is in your favour today. ',
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                CommonElevatedButton(
                  width: 135.w,
                  label: 'Play Games',
                  bgColor: Colors.white,
                  textColor: Colors.black,
                  onPressed: () {
                    context.pop();
                    context.pop();
                    context.pushReplacement(Routes.gameLandingPage);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
