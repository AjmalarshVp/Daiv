import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class HelpCenterCard extends StatelessWidget {
  const HelpCenterCard({super.key, required this.cardName});
  final String cardName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient:
            theme.extension<CustomCardTheme>()!.outLineDisableBorderGradient,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Container(
        height: 65.h,
        width: MediaQuery.sizeOf(context).width,
        margin: const EdgeInsets.all(1),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidget(
              textContent: cardName,
              tStyle: style.bold18!.copyWith(
                color: Colors.black,
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: theme
                    .extension<CustomCardTheme>()!
                    .outLineDisableBorderGradient,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Container(
                height: 40.h,
                width: 40.w,
                margin: const EdgeInsets.all(1),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                child: CustomSvgIcons(
                  icon: SvgIcons.rightArrowIcon,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
