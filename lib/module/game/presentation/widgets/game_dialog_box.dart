import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';

class GameDialogBox {
  static showFailureDialog(BuildContext context,
      {String? desc, String? buttonName, VoidCallback? onTap}) {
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
            height: 379.h,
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
                  textContent: desc ??
                      'Luck not in your favour, read your today’s Astro and try again tomorrow..',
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
                  label: buttonName ?? 'Read Astro',
                  bgColor: Colors.white,
                  buttonWidget: Center(
                    child: TextWidget(
                      tStyle: Theme.of(context)
                          .extension<TextStyleThemeExtension>()!
                          .bold16!
                          .copyWith(color: Colors.black),
                      textContent: buttonName ?? 'Read Astro',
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
                  textContent: 'Nice job',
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
                    textContent: 'Try Again!!',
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
                  buttonWidget: Center(
                    child: TextWidget(
                      tStyle: Theme.of(context)
                          .extension<TextStyleThemeExtension>()!
                          .bold16!
                          .copyWith(color: Colors.black),
                      textContent: 'Read Astro',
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
                  buttonWidget: Center(
                    child: TextWidget(
                      tStyle: Theme.of(context)
                          .extension<TextStyleThemeExtension>()!
                          .bold16!
                          .copyWith(color: Colors.black),
                      textContent: 'Play Games',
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
                  textContent: 'Earned $coins Coins !!',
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
                      desc ?? 'Congratulations! Luck is in your favour today. ',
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
                  label: buttonName ?? 'Play Games',
                  bgColor: Colors.white,
                  buttonWidget: Center(
                    child: TextWidget(
                      tStyle: Theme.of(context)
                          .extension<TextStyleThemeExtension>()!
                          .bold16!
                          .copyWith(color: Colors.black),
                      textContent: buttonName ?? 'Play Games',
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
