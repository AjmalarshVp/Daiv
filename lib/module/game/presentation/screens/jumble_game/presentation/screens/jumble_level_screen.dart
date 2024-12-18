import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/domain/i_jumbele_game_repository.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/domain/jumbele_game_repository.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/presentation/argumenets/jumble_word_args.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/presentation/bloc/jumble_game_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class JumbleLevelScreen extends StatefulWidget {
  const JumbleLevelScreen({super.key});

  @override
  State<JumbleLevelScreen> createState() => _JumbleLevelScreenState();
}

class _JumbleLevelScreenState extends State<JumbleLevelScreen> {
  final ValueNotifier<int> selectedFlower = ValueNotifier<int>(0);
  int currentLevel = 0;
  late JumbleGame jumbleGame;
  bool isLoading = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return BlocProvider(
      create: (context) =>
          JumbleGameBloc(IJumbleGameRepositoryImpl())..add(GetJumbleGame()),
      child: BlocListener<JumbleGameBloc, JumbleGameState>(
        listener: (context, state) {
          print("..........state.....$state");
          if (state is GetJumbleWordsState) {
            jumbleGame = state.jumbleGame;
            currentLevel = state.jumbleGame.nextLevel ?? 0;
            print("........currentLevel${currentLevel}");
          }
          if (state is ShowLoadingIndicator) {
            isLoading = true;
          }
          if (state is HideLoadingIndicator) {
            isLoading = false;
          }
        },
        child: CustomScaffold(
          backgroundColor: Colors.white,
          appBar: CustomAppBar(title: 'Jumble words'),
          body: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  AssetsPath.bg,
                ),
                fit: BoxFit.fill,
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: BlocBuilder<JumbleGameBloc, JumbleGameState>(
                  builder: (context, state) {
                    return isLoading
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              TextWidget(
                                textContent: 'Levels',
                                tStyle: style.bold28PrimaryColor!.copyWith(
                                  color: Colors.black,
                                ),
                              ),
                              59.hGap,
                              SizedBox(
                                height: 600.h,
                                child: ValueListenableBuilder(
                                  valueListenable: selectedFlower,
                                  builder: (context, val, _) {
                                    return GridView.builder(
                                      gridDelegate:
                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 3,
                                        childAspectRatio: 0.9,
                                        crossAxisSpacing: 5,
                                        mainAxisSpacing: 5,
                                      ),
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        return GestureDetector(
                                          onTap: () {
                                            context.push(
                                                Routes.jumbleGameScreen,
                                                extra: JumbleWordArgs(
                                                    jumbleGame: jumbleGame));
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              color:
                                                  // val == index
                                                  //     ? const Color(0xffCD9738)
                                                  //     :
                                                  null,
                                            ),
                                            child: DecoratedBox(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                gradient:
                                                    // val == index
                                                    //     ? theme
                                                    //         .extension<CustomCardTheme>()!
                                                    //         .outLineBorderGradient
                                                    //     :
                                                    theme
                                                        .extension<
                                                            CustomCardTheme>()!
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
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  children: [
                                                    CustomSvgIcons(
                                                      height: 40.h,
                                                      icon: currentLevel ==
                                                              (index + 1)
                                                          ? SvgIcons.unlockIcon
                                                          : currentLevel <=
                                                                  (index + 1)
                                                              ? SvgIcons
                                                                  .lockIcon
                                                              : SvgIcons
                                                                  .lockIcon,

                                                      // (currentLevel == index)
                                                      //     ? currentLevel <= index
                                                      //         ? SvgIcons.sortingIcon
                                                      //         : SvgIcons.unlockIcon
                                                      //     : SvgIcons.lockIcon,
                                                    ),
                                                    TextWidget(
                                                      textContent:
                                                          'Level $index',
                                                      tStyle: style.regular16!
                                                          .copyWith(
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),
                            ],
                          );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
