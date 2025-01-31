import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

import '../../../../utils/constants/assets_path.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CoinsCard extends StatelessWidget {
  const CoinsCard({
    super.key,
    required this.onPressed,
    required this.mudras,
  });

  final VoidCallback onPressed;
  final int mudras;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 140.h,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            // gradient: RadialGradient(
            //   colors: [
            //     const Color(0xffF3F1EB).withOpacity(0.100),
            //     const Color(0xff67687C).withOpacity(0.100),
            //   ],
            //   stops: const [0, 100],
            // ),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                spreadRadius: 2,
                blurRadius: 2,
              ),
            ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Use AssetsPath for the image
            Image.asset(
              AssetsPath.mudraTopCoin, // Reference AssetsPath constant
              height: 60,
              width: 60,
              fit: BoxFit.contain,
            ),
            TextWidget(
              textContent:    appLocalization.myMudras(mudras) ,
              tStyle: style.extraMediumGrey12!.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
