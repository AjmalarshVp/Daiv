import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

class SpinnerDialogBox {
  static showFailureDialog(BuildContext context,
      {String? desc, String? buttonName}) {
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
            height: 390.h,
            width: 250.w,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: CustomSvgIcons(
                    height: 30.h,
                    onTap: () {
                      context.pop();
                      context.pop();
                    },
                    icon: SvgIcons.closeCircleIcon,
                  ),
                ),
                TextWidget(
                  textContent: 'Oops !',
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .bold28PrimaryColor!
                      .copyWith(
                        color: Colors.black,
                      ),
                ),
                TextWidget(
                  textContent: desc ?? appLocalization.noRewardsThisTime,
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.black,
                      ),
                ),
                const Spacer(),
                Image.asset(GifPath.sad),
                const Spacer(),
                CommonElevatedButton(
                  height: 50,
                  width: 135.w,
                  label: appLocalization.readAstro,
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
            height: 390.h,
            width: 250.w,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: CustomSvgIcons(
                    height: 30.h,
                    onTap: () {
                      context.pop();
                    },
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
                  textContent: appLocalization.tryAgainF,
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular14!
                      .copyWith(
                        color: Colors.white,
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
            height: 390.h,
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
                  textContent: appLocalization.wellPlayed,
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
                        color: Colors.black,
                      ),
                ),
                CommonElevatedButton(
                  width: 135.w,
                  label: appLocalization.coinsHistory,
                  bgColor: Colors.black,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static showWohDialog(
    BuildContext context, {
    String? buttonName,
    String? desc,
    String? value,
  }) {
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
            height: 390.h,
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
                  textContent: appLocalization.wohoooo,
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .bold28PrimaryColor!
                      .copyWith(
                        color: Colors.black,
                      ),
                ),

                // const Spacer(),
                Image.asset(
                  GifPath.mudras,
                  height: 160,
                  width: 160,
                  fit: BoxFit.cover,
                ),
                10.hGap,
                TextWidget(
                  textContent: value ?? "",
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .bold16!
                      .copyWith(
                        color: Colors.black,
                      ),
                ),
                15.hGap,
                CommonElevatedButton(
                  height: 40,
                  width: 135.w,
                  label: appLocalization.coinsHistory,
                  onPressed: () {
                    context.pop();
                    context.push(Routes.mudrasReportScreen);
                  },
                  labelTStyle:
                      const TextStyle(color: Colors.white, fontSize: 14),
                ),
                10.hGap,
              ],
            ),
          ),
        );
      },
    );
  }
}
