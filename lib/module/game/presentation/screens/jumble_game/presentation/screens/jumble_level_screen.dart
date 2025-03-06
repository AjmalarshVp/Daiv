import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_game_levels_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/domain/jumble_game_repository_impl.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/presentation/bloc/jumble_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

class JumbleLevelScreen extends StatefulWidget {
  const JumbleLevelScreen({super.key});

  @override
  State<JumbleLevelScreen> createState() => _JumbleLevelScreenState();
}

class _JumbleLevelScreenState extends State<JumbleLevelScreen> {
  final ValueNotifier<int> selectedFlower = ValueNotifier<int>(0);

  bool isLoading = false;
  JumbleGameLevelsModel? levels;
  List<LevelModel> levelData = [];

  int? nextLevel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => JumbleBloc(JumbleGameRepositoryImpl())
        ..add(GetJumbleWordsLevelsEvent()),
      child: BlocConsumer<JumbleBloc, JumbleState>(
        listener: (context, state) {
          if (state is JumbleGameLoadingState) {
            isLoading = true;
          }
          if (state is JumbleWordsLevelsFetchedState) {
            levels = state.levels;
            levelData.clear();
            if (levels != null) {
              levels?.userJumbleMap.forEach((a, b) {
                levelData.add(LevelModel(level: int.parse(a), isUnlocked: b));
              });
              if (levels!.nextLevel == null) {
                levelData.firstWhere((e) => e.level == 1).isUnlocked = true;
              } else {
                nextLevel = levels!.nextLevel;

                for (int i = 0; i < levelData.length; i++) {
                  if (i + 1 == nextLevel) {
                    levelData[i].isUnlocked = true;
                  } else {
                    levelData[i].isUnlocked = false;
                  }
                }
              }
            }
            isLoading = false;
          }
        },
        builder: (context, state) {
          return CustomScaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(title: appLocalization.jumbleWords),
            body: Container(
              // decoration: const BoxDecoration(
              //   image: DecorationImage(
              //     image: AssetImage(
              //       AssetsPath.bg,
              //     ),
              //     fit: BoxFit.fill,
              //   ),
              // ),
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextWidget(
                        textContent: appLocalization.levels,
                        tAlign: TextAlign.center,
                        tStyle: style.bold28PrimaryColor!.copyWith(
                          color: Colors.black,
                        ),
                      ),
                      59.hGap,
                      if (isLoading)
                        const Center(child: CircularProgressIndicator())
                      else if (levelData.isNotEmpty)
                        SizedBox(
                          height: 600.h,
                          child: ValueListenableBuilder(
                            valueListenable: selectedFlower,
                            builder: (context, val, _) {
                              return GridView.builder(
                                itemCount: levelData.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  childAspectRatio: 0.9,
                                  crossAxisSpacing: 5,
                                  mainAxisSpacing: 5,
                                ),
                                itemBuilder: (BuildContext context, int index) {
                                  return GestureDetector(
                                    onTap: () {
                                      if (levelData[index].isUnlocked) {
                                        context
                                            .push(Routes.jumbleGameScreen)
                                            .then((v) {
                                          if (context.mounted) {
                                            context.read<JumbleBloc>().add(
                                                GetJumbleWordsLevelsEvent());
                                          }
                                        });
                                      }
                                    },
                                    child: Opacity(
                                      opacity: (nextLevel != null &&
                                              index < (nextLevel! - 1))
                                          ? 0.4
                                          : 1,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          color: null,
                                        ),
                                        child: DecoratedBox(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            gradient: theme
                                                .extension<CustomCardTheme>()!
                                                .outLineDisableBorderGradient,
                                          ),
                                          child: Container(
                                            height: 112.h,
                                            width: 104.w,
                                            margin: const EdgeInsets.all(1),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              color: Colors.white,
                                            ),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                CustomSvgIcons(
                                                  height: 40.h,
                                                  icon: levelData[index]
                                                          .isUnlocked
                                                      ? SvgIcons.unlockIcon
                                                      : (nextLevel != null &&
                                                              index <
                                                                  (nextLevel! -
                                                                      1))
                                                          ? SvgIcons
                                                              .levelsDisabledIcon
                                                          : SvgIcons.lockIcon,
                                                ),
                                                TextWidget(
                                                  textContent:
                                                      '${appLocalization.level} ${levelData[index].level}',
                                                  tStyle:
                                                      style.regular16!.copyWith(
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        )
                      else
                        Center(
                          child: Text(appLocalization.noLevelsFound,
                              style: style.regular14lightGrey),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class LevelModel {
  final int level;
  bool isUnlocked;

  LevelModel({required this.level, required this.isUnlocked});

  @override
  String toString() {
    return 'level $level, isUnlocked $isUnlocked';
  }
}
