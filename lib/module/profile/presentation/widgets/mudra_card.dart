import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/constants/assets_path.dart';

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

    return GestureDetector(
      onTap: onPressed,
      child: Container(

        width: 137,
        margin: const EdgeInsets.only(
          top: 1,
          left: 1,
          bottom: 1,
        ),

        decoration: BoxDecoration(
          color: Colors.white,

          boxShadow: [
            BoxShadow(
              color: Colors.black38,
              spreadRadius: 0,
              blurRadius: 10,
              // offset: const Offset(0, 5),
            ),
          ],
          // gradient: theme.extension<CustomCardTheme>()!.gameCardGradient,
          borderRadius: BorderRadius.circular(12),
        ),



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
              textContent: "My Mudras : $mudras",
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
