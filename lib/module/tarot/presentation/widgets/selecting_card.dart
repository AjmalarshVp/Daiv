import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SelectingCard extends StatelessWidget {
  const SelectingCard(
      {super.key,
      required this.cardDsc,
      required this.cardAssets,
      required this.onPressed});

  final String cardDsc;
  final String cardAssets;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

    double getDynamicFontSize(String text, {String language = 'en'}) {
      double baseSize = language == 'kn' ? 11 : 10;
      double scaleFactor = language == 'kn' ? 0.5 : 0.1;
      double extraSize = text.length * scaleFactor;
      return baseSize + extraSize;
    }


    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 387.h,
        width: 161.w,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              cardAssets,
            ),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            65.hGap,
            SizedBox(
              width: 108.w,
              height: 231.h,
              child: TextWidget(
                textContent: cardDsc,
                tStyle: style.medium14!.copyWith(
                  color: Colors.black,
                ),
              ),
            ),
            // 170.hGap,
            // const Spacer(),
            TextWidget(
              textContent: appLocalization.tapToSelect,
              tStyle: style.medium14!.copyWith(
                fontSize: getDynamicFontSize(appLocalization.tapToSelect),

                color: Colors.black,
              ),
            ),
            // const Spacer(),
          ],
        ),
      ),
    );
  }
}
