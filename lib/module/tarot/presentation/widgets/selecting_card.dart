import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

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
          children: [
            65.hGap,
            SizedBox(
              width: 108.w,
              child: TextWidget(
                textContent: cardDsc,
                tStyle: style.medium14!.copyWith(
                  color: Colors.black,
                ),
              ),
            ),
            170.hGap,
            TextWidget(
              textContent: 'Tap to select',
              tStyle: style.medium14!.copyWith(
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
