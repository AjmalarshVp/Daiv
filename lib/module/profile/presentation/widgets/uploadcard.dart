import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';

class ShaUpload extends StatelessWidget {
  const ShaUpload({
    super.key,
    required this.onPressed,
  });
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: onPressed,
      child: DecoratedBox(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 0,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
          // gradient: theme.extension<CustomCardTheme>()!.gameCardGradient,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          margin: const EdgeInsets.only(
            top: 1,
            left: 1,
            bottom: 1,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Container(
            height: 190.h,
            width: 110.w,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              // gradient: RadialGradient(
              //   colors: [
              //     const Color(0xffF3F1EB).withOpacity(0.100),
              //     const Color(0xff67687C).withOpacity(0.100),
              //   ],
              //   stops: const [0, 100],
              // ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomSvgIcons(icon: SvgIcons.camera),
                10.hGap,
                Text(
                  appLocalization.addShan,
                  style: style.medium18!.copyWith(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
