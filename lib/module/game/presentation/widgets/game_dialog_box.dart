import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

class GameDialogBox {
  static showFailureDialog(BuildContext context,
      {String? desc,
      String? buttonName,
      VoidCallback? onTap,
      VoidCallback? onBackButton}) {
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
            height: 379.h,
            width: 250.w,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: CustomSvgIcons(
                    height: 30.h,
                    onTap: onBackButton ??
                        () {
                          context.pop();
                        },
                    icon: SvgIcons.closeCircleIcon,
                  ),
                ),
                TextWidget(
                  textContent: appLocalization.ohNo,
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .bold28PrimaryColor!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                TextWidget(
                  textContent: desc ?? appLocalization.luckNotInFav,
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                const Spacer(),
                Image.asset(GifPath.sad),
                const Spacer(),
                CommonElevatedButton(
                  width: 135.w,
                  label: buttonName ?? appLocalization.readAstro,
                  bgColor: Colors.white,
                  buttonWidget: Center(
                    child: TextWidget(
                      tStyle: Theme.of(context)
                          .extension<TextStyleThemeExtension>()!
                          .bold16!
                          .copyWith(color: Colors.black),
                      textContent: buttonName ?? appLocalization.readAstro,
                    ),
                  ),
                  onPressed: onTap,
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
                GestureDetector(
                  onTap: () {
                    context.pop();
                  },
                  child: TextWidget(
                    textContent: appLocalization.tryAgainF,
                    tStyle: theme
                        .extension<TextStyleThemeExtension>()!
                        .regular14!
                        .copyWith(
                          color: Colors.white,
                        ),
                  ),
                ),
                const Spacer(),
                TextWidget(
                  textContent: appLocalization.oopsText,
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                CommonElevatedButton(
                  width: 135.w,
                  label: appLocalization.readAstro,
                  bgColor: Colors.white,
                  buttonWidget: Center(
                    child: TextWidget(
                      tStyle: Theme.of(context)
                          .extension<TextStyleThemeExtension>()!
                          .bold16!
                          .copyWith(color: Colors.black),
                      textContent: appLocalization.readAstro,
                    ),
                  ),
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
                  textContent: appLocalization.goodTry,
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .bold28PrimaryColor!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                TextWidget(
                  textContent: appLocalization.keepItUp,
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                const Spacer(),
                TextWidget(
                  textContent: appLocalization.congratulationsLuckInYourFavour,
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                CommonElevatedButton(
                  width: 135.w,
                  label: appLocalization.playGames,
                  bgColor: Colors.white,
                  buttonWidget: Center(
                    child: TextWidget(
                      tStyle: Theme.of(context)
                          .extension<TextStyleThemeExtension>()!
                          .bold16!
                          .copyWith(color: Colors.black),
                      textContent: appLocalization.playGames,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static showWohDialog(BuildContext context,
      {String? buttonName, String? desc, VoidCallback? onTap, int coins = 50}) {
    final theme = Theme.of(context);
    final appLocalization = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      barrierDismissible: false,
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
                TextWidget(
                  textContent: appLocalization.wohoooo,
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .bold28PrimaryColor!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                TextWidget(
                  textContent: appLocalization.earned50Coins(coins),
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                const Spacer(),
                Image.asset(GifPath.mudras),
                const Spacer(),
                TextWidget(
                  textContent:
                      desc ?? appLocalization.congratulationsLuckInYourFavour,
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.white,
                      ),
                ),
                8.hGap,
                CommonElevatedButton(
                  width: 135.w,
                  label: buttonName ?? appLocalization.playGames,
                  bgColor: Colors.white,
                  buttonWidget: Center(
                    child: TextWidget(
                      tStyle: Theme.of(context)
                          .extension<TextStyleThemeExtension>()!
                          .bold16!
                          .copyWith(color: Colors.black),
                      textContent: buttonName ?? appLocalization.playGames,
                    ),
                  ),
                  onPressed: onTap,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
