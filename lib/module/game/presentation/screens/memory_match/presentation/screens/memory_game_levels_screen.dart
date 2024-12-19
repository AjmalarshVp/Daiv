import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/domain/memory_game_repo_impl.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/presentation/bloc/memory_game_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MemoryGameLevelsScreen extends StatefulWidget {
  const MemoryGameLevelsScreen({super.key});

  @override
  State<MemoryGameLevelsScreen> createState() => _MemoryGameLevelsScreenState();
}

class _MemoryGameLevelsScreenState extends State<MemoryGameLevelsScreen> {
  late MemoryGameBloc _bloc;

  @override
  void initState() {
    _bloc = MemoryGameBloc(MemoryGameRepoImpl())..add(GetMemoryGameEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Memory Match',
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              AssetsPath.signUpCover,
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: BlocProvider(
          create: (context) => _bloc,
          child: Column(
            children: [
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      30.hGap,
                      Text(
                        'Levels',
                        style: style.bold18,
                      ),
                      60.hGap,
                      BlocBuilder<MemoryGameBloc, MemoryGameState>(
                        builder: (context, state) {
                          if (state is MemoryGameStartState) {
                            if (state.allImage.isEmpty) {
                              return const SizedBox.shrink();
                            }
                            return Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: List.generate(
                                state.allImage.length,
                                (index) => LevelWidget(
                                  theme: theme,
                                  style: style,
                                  level: state.allImage[index].currentLevel
                                      .toString(),
                                ),
                              ),
                            );
                          } else {
                            return const CircularProgressIndicator();
                          }
                        },
                      ),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                      //   children: [
                      //     LevelWidget(
                      //       theme: theme,
                      //       style: style,
                      //       level: '1',
                      //     ),
                      //     LevelWidget(
                      //       theme: theme,
                      //       style: style,
                      //       level: '2',
                      //       isLocked: true,
                      //     ),
                      //     LevelWidget(
                      //       theme: theme,
                      //       style: style,
                      //       level: '3',
                      //       isLocked: true,
                      //     ),
                      //   ],
                      // ),
                      // 10.hGap,
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                      //   children: [
                      //     LevelWidget(
                      //       theme: theme,
                      //       style: style,
                      //       level: '4',
                      //       isLocked: true,
                      //     ),
                      //     LevelWidget(
                      //       theme: theme,
                      //       style: style,
                      //       level: '5',
                      //       isLocked: true,
                      //     ),
                      //     LevelWidget(
                      //       theme: theme,
                      //       style: style,
                      //       level: '6',
                      //       isLocked: true,
                      //     ),
                      //   ],
                      // ),
                      // 10.hGap,
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                      //   children: [
                      //     LevelWidget(
                      //       theme: theme,
                      //       style: style,
                      //       level: '7',
                      //       isLocked: true,
                      //     ),
                      //     LevelWidget(
                      //       theme: theme,
                      //       style: style,
                      //       level: '8',
                      //       isLocked: true,
                      //     ),
                      //     LevelWidget(
                      //       theme: theme,
                      //       style: style,
                      //       level: '9',
                      //       isLocked: true,
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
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
    return GestureDetector(
      onTap: () {
        if (!isLocked) {
          context.push(Routes.memoryGameScreen);
        }
      },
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
              icon:
                  isLocked ? SvgIcons.levelLockIcon : SvgIcons.levelUnlockIcon,
            ),
            Text(
              'Level $level',
              style: style.medium14,
            ),
          ],
        ),
      ),
    );
  }
}
