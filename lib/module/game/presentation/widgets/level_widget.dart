import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/model/memory_game_model.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class LevelWidget extends StatelessWidget {
  const LevelWidget({
    super.key,
    required this.theme,
    required this.style,
    required this.level,
    this.isLocked = false,
    required this.images,
    required this.id,
    this.nextId,
    required this.onTap,
    this.isDisabled = false,
  });

  final ThemeData theme;
  final TextStyleThemeExtension style;
  final String level;
  final bool isLocked;
  final List<AllGameImage> images;
  final int id;
  final int? nextId;
  final VoidCallback onTap;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: isDisabled ? 0.4 : 1,
        child: Container(
          height: 120.h,
          width: 90.w,
          alignment: Alignment.center,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(
              color: theme.disabledColor,
            ),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomSvgIcons(
                icon: isLocked
                    ? SvgIcons.levelLockIcon
                    : isDisabled
                        ? SvgIcons.levelsDisabledIcon
                        : SvgIcons.levelUnlockIcon,
              ),
              Text(
                '${appLocalization.level} $level',
                style: style.medium14,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
