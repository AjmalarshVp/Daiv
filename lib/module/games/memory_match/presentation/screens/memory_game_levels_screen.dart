import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/presentation/screens/astro_details_screen.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class MemoryGameLevelsScreen extends StatelessWidget {
  const MemoryGameLevelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Memory Match',
      ),
      body: Stack(
        children: [
          Image.asset(
            AssetsPath.signUpCover,
            fit: BoxFit.cover,
            width: double.maxFinite,
            height: size.height,
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  5.hGap,
                  Text('Levels', style: style.bold18),
                  60.hGap,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      LevelWidget(
                        theme: theme,
                        style: style,
                        level: '1',
                      ),
                      LevelWidget(
                        theme: theme,
                        style: style,
                        level: '2',
                        isLocked: true,
                      ),
                      LevelWidget(
                        theme: theme,
                        style: style,
                        level: '3',
                        isLocked: true,
                      ),
                    ],
                  ),
                  10.hGap,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      LevelWidget(
                        theme: theme,
                        style: style,
                        level: '4',
                        isLocked: true,
                      ),
                      LevelWidget(
                        theme: theme,
                        style: style,
                        level: '5',
                        isLocked: true,
                      ),
                      LevelWidget(
                        theme: theme,
                        style: style,
                        level: '6',
                        isLocked: true,
                      ),
                    ],
                  ),
                  10.hGap,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      LevelWidget(
                        theme: theme,
                        style: style,
                        level: '7',
                        isLocked: true,
                      ),
                      LevelWidget(
                        theme: theme,
                        style: style,
                        level: '8',
                        isLocked: true,
                      ),
                      LevelWidget(
                        theme: theme,
                        style: style,
                        level: '9',
                        isLocked: true,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LevelWidget extends StatelessWidget {
  const LevelWidget({
    super.key,
    required this.theme,
    required this.style,
    required this.level,
    this.isLocked = false,
  });

  final ThemeData theme;
  final TextStyleThemeExtension style;
  final String level;
  final bool isLocked;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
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
            icon: isLocked ? SvgIcons.levelLockIcon : SvgIcons.levelUnlockIcon,
          ),
          Text(
            'Level $level',
            style: style.medium14,
          ),
        ],
      ),
    );
  }
}
