import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SacredCards extends StatelessWidget {
  const SacredCards({super.key, this.asset, this.desc});
  final String? asset;
  final String? desc;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    bool isSpecialDesc = desc == "Reveal your divine message.";
    final appLocalization = AppLocalizations.of(context)!;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            asset ?? AssetsPath.tarotCloseCard,
          ),
        ),
      ),
      child: Column(
        children: [
          45.hGap,
          SizedBox(
            width: isSpecialDesc ? 75.w : 85.w,
            height: 112.h,
            child: SingleChildScrollView(
              child: TextWidget(
                textContent: desc ?? '"${appLocalization.revealDivineMessage}"',
                tStyle: style.regular10!.copyWith(
                  color: Colors.black,
                ),
                overFlow: desc == null ? null : TextOverflow.fade,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
