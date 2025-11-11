import 'package:daiv/utils/common_widgets/custom_border_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/constants/assets_path.dart';

class FollowingCards extends StatelessWidget {
  final String imagePath;
  final String name;
  final bool status;
  final VoidCallback onButtonPressed;
  final VoidCallback? onTap;
  final bool isFollowWidget;
  final bool buttonLoading;

  const FollowingCards(
      {super.key,
      required this.imagePath,
      required this.name,
      required this.status,
      required this.onButtonPressed,
        this.onTap,
      required this.isFollowWidget,
      required this.buttonLoading});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

    double getLocalizationsWidth(AppLocalizations appLocalization) {
      String text = appLocalization.unFollow;
      double baseWidth = 55;
      double extraWidth = text.length * 5;
      return baseWidth + extraWidth;
    }

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                imagePath.isEmpty
                    ? const CircleAvatar(
                        radius: 23,
                        backgroundImage: AssetImage(AssetsPath.daivLogo),
                      )
                    : CircleAvatar(
                        radius: 20,
                        backgroundImage: NetworkImage(imagePath),
                        onBackgroundImageError: (_, __) =>
                            const Icon(Icons.error),
                      ),
                20.wGap,
                Container(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.3,
                  ),
                  child: TextWidget(
                    textContent:
                        name.isEmpty ? appLocalization.unavailable : name,
                    tStyle: style.bold14!.copyWith(
                      color: Colors.black,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
            buttonLoading
                ? const CircularProgressIndicator()
                : GestureDetector(
                    onTap: onButtonPressed,
                    child: GradientBorderContainer(
                      padding: EdgeInsets.zero,
                      // width: getLocalizationsWidth(appLocalization),
                      width: 84.w,
                      height: 32.h,
                      borderRadius: 8,
                      gradientColors: const [
                        Color(0xFFFFEAAE),
                        Color(0xFFCD9738),
                      ],
                      child: Text(
                        isFollowWidget
                            ? status
                                ? appLocalization.unFollow
                                : appLocalization.follow
                            : appLocalization.unFollow,
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
