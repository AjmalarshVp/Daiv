import 'dart:async';

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_result_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_word_game_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/domain/jumble_game_repository_impl.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/presentation/bloc/jumble_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../widgets/game_dialog_box.dart';

class JumbleGameScreen extends StatefulWidget {
  const JumbleGameScreen({super.key});

  @override
  State<JumbleGameScreen> createState() => _JumbleGameScreenState();
}

class _JumbleGameScreenState extends State<JumbleGameScreen> {
  List<String> availableWords = [];
  List<List<String>> rows = [];
  Set<String> selectedWords = {};
  final ValueNotifier<double> timeVal = ValueNotifier<double>(30);
  late Timer? timer;

  String get formattedTime {
    int minutes = timeVal.value ~/ 60;
    int seconds = (timeVal.value % 60).toInt();
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void initializeGame(List<String> words, int rowCount) {
    availableWords = List.from(words);
    rows = List.generate(rowCount, (index) => []);
  }

  void onWordTapped(String word, JumbleWordGameModel data) {
    setState(() {
      if (selectedWords.contains(word)) {
        // Remove word from rows and selected list
        selectedWords.remove(word);
        for (var row in rows) {
          row.remove(word);
        }
      } else {
        // Add word to first available row
        for (int i = 0; i < rows.length; i++) {
          if (rows[i].length <
              data.rowIndexAndWordCounts[i].wordCount!.toInt()) {
            rows[i].add(word);
            selectedWords.add(word);
            break;
          }
        }
      }
    });
  }

  @override
  void initState() {
    super.initState();
  }

  JumbleWordGameModel? jumbleWordData;
  bool isLoading = false;
  String errorMessage = "No game found. Please come back later";
  bool isTimesUp = false;
  bool isResultsChecking = false;
  JumbleGameResultModel? jumbleGameResult;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocProvider(
      create: (context) =>
          JumbleBloc(JumbleGameRepositoryImpl())..add(GetJumbleGameDataEvent()),
      child: BlocConsumer<JumbleBloc, JumbleState>(
        listener: (context, state) {
          if (state is JumbleGameLoadingState) {
            isLoading = true;
          }
          if (state is JumbleGameLevelFetchedState) {
            jumbleWordData = state.gameData;
            if (jumbleWordData != null) {
              initializeGame(jumbleWordData!.jumbledWords,
                  jumbleWordData!.rowCount!.toInt());
              isLoading = false;
              timer = Timer.periodic(const Duration(seconds: 1), (_) {
                if (timeVal.value > 0) {
                  timeVal.value--;
                } else {
                  isTimesUp = true;
                  // showDialog(
                  //   context: context,
                  //   builder: (BuildContext ctx) {
                  //     return Dialog(
                  //       child: Container(
                  //         padding: EdgeInsets.symmetric(
                  //             horizontal: 15.w, vertical: 15.h),
                  //         decoration: BoxDecoration(
                  //             color: const Color(0xff878585),
                  //             borderRadius: BorderRadius.circular(12)),
                  //         height: 370.h,
                  //         width: 250.w,
                  //         child: Column(
                  //           children: [
                  //             Align(
                  //               alignment: Alignment.centerRight,
                  //               child: CustomSvgIcons(
                  //                 height: 30.h,
                  //                 onTap: () => context.pop(),
                  //                 icon: SvgIcons.closeCircleIcon,
                  //               ),
                  //             ),
                  //             TextWidget(
                  //               textContent: 'Oh no!',
                  //               tStyle: theme
                  //                   .extension<TextStyleThemeExtension>()!
                  //                   .bold28PrimaryColor!
                  //                   .copyWith(
                  //                     color: Colors.white,
                  //                   ),
                  //             ),
                  //             TextWidget(
                  //               textContent: 'Time is up!',
                  //               tStyle: theme
                  //                   .extension<TextStyleThemeExtension>()!
                  //                   .regular14!
                  //                   .copyWith(
                  //                     color: Colors.white,
                  //                   ),
                  //             ),
                  //             const Spacer(),
                  //             Image.asset(GifPath.sad),
                  //             const Spacer(),
                  //             CommonElevatedButton(
                  //               width: 135.w,
                  //               label: 'Try again',
                  //               bgColor: Colors.white,
                  //               onPressed: () {
                  //                 ctx.pop();
                  //                 ctx.pushReplacement(Routes.jumbleGameScreen);
                  //               },
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //     );
                  //   },
                  // );
                  GameDialogBox.showFailureDialog(context,
                      buttonName: 'Try again!',
                      desc: 'Time is up!', onTap: () {
                        context.pop();
                        context.pop();
                      });
                  return timer?.cancel();
                }
              });
            }
          }
          if (state is ErrorFetchingJumbleDataState) {
            isLoading = false;
          }
          if (state is JumbleGameResultsCheckingState) {
            isResultsChecking = true;
          }
          if (state is JumbleGameResultsFetchedState) {
            jumbleGameResult = state.results;
            isResultsChecking = false;
            if (jumbleGameResult != null) {
               timer?.cancel();
              if (jumbleGameResult!.currentAttemptSuccessful! &&
                  jumbleGameResult!.gameCompleted!) {
                // showDialog(
                //   context: context,
                //   builder: (BuildContext context) {
                //     return Dialog(
                //       backgroundColor: Colors.transparent,
                //       child: Container(
                //         padding: EdgeInsets.symmetric(
                //             horizontal: 15.w, vertical: 15.h),
                //         decoration: BoxDecoration(
                //             color: const Color(0xff878585),
                //             borderRadius: BorderRadius.circular(12)),
                //         height: 370.h,
                //         width: 250.w,
                //         child: Column(
                //           children: [
                //             Align(
                //               alignment: Alignment.centerRight,
                //               child: CustomSvgIcons(
                //                 height: 30.h,
                //                 onTap: () => context.pop(),
                //                 icon: SvgIcons.closeCircleIcon,
                //               ),
                //             ),
                //             TextWidget(
                //               textContent: 'Wohooo!',
                //               tStyle: theme
                //                   .extension<TextStyleThemeExtension>()!
                //                   .bold28PrimaryColor!
                //                   .copyWith(
                //                     color: Colors.white,
                //                   ),
                //             ),
                //             TextWidget(
                //               textContent: 'Earned 50 Mudras !!',
                //               tStyle: theme
                //                   .extension<TextStyleThemeExtension>()!
                //                   .regular14!
                //                   .copyWith(
                //                     color: Colors.white,
                //                   ),
                //             ),
                //             const Spacer(),
                //             TextWidget(
                //               textContent: 'Congratulations! Levelled up',
                //               tStyle: theme
                //                   .extension<TextStyleThemeExtension>()!
                //                   .regular14!
                //                   .copyWith(
                //                     color: Colors.white,
                //                   ),
                //             ),
                //             CommonElevatedButton(
                //               width: 135.w,
                //               label:
                //                   'Level ${jumbleGameResult!.levelCompleted!.toInt() + 1}',
                //               bgColor: Colors.white,
                //               labelTStyle: const TextStyle(
                //                 color: Colors.black,
                //               ),
                //               onPressed: () {
                //                 context.pop();
                //                 context.pop();
                //               },
                //             ),
                //           ],
                //         ),
                //       ),
                //     );
                //   },
                // );
                GameDialogBox.showFailureDialog(context,
                    buttonName: 'Try again!',
                    desc: 'Try again, make it count!', onTap: () {
                      context.pop();
                      context.pop();
                    });

              } else {
                GameDialogBox.showWohDialog(context,
                    desc: 'Congratulations Levelled Up',
                    buttonName: 'Level ${jumbleGameResult!.levelCompleted!.toInt() + 1}', onTap: () {
                      context.pop();
                      context.pop();
                    });
                // showDialog(
                //   context: context,
                //   builder: (BuildContext ctx) {
                //     return Dialog(
                //       child: Container(
                //         padding: EdgeInsets.symmetric(
                //             horizontal: 15.w, vertical: 15.h),
                //         decoration: BoxDecoration(
                //             color: const Color(0xff878585),
                //             borderRadius: BorderRadius.circular(12)),
                //         height: 370.h,
                //         width: 250.w,
                //         child: Column(
                //           children: [
                //             Align(
                //               alignment: Alignment.centerRight,
                //               child: CustomSvgIcons(
                //                 height: 30.h,
                //                 onTap: () => context.pop(),
                //                 icon: SvgIcons.closeCircleIcon,
                //               ),
                //             ),
                //             TextWidget(
                //               textContent: 'Oh no!',
                //               tStyle: theme
                //                   .extension<TextStyleThemeExtension>()!
                //                   .bold28PrimaryColor!
                //                   .copyWith(
                //                     color: Colors.white,
                //                   ),
                //             ),
                //             TextWidget(
                //               textContent: 'Try again, make it count!',
                //               tStyle: theme
                //                   .extension<TextStyleThemeExtension>()!
                //                   .regular14!
                //                   .copyWith(
                //                     color: Colors.white,
                //                   ),
                //             ),
                //             const Spacer(),
                //             CommonElevatedButton(
                //               width: 135.w,
                //               label: 'Try again',
                //               bgColor: Colors.white,
                //               buttonWidget: Center(
                //                 child: TextWidget(
                //                   tStyle: Theme.of(context)
                //                       .extension<TextStyleThemeExtension>()!
                //                       .bold16!
                //                       .copyWith(color: Colors.black),
                //                   textContent: 'Try again',
                //                 ),
                //               ),
                //               onPressed: () {
                //                 ctx.pop();
                //                 ctx.pushReplacement(Routes.jumbleGameScreen);
                //               },
                //             ),
                //           ],
                //         ),
                //       ),
                //     );
                //   },
                // );
              }
              return timer?.cancel();

            }
          }
        },
        builder: (context, state) {
          if (isLoading) {
            return const CustomScaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          if (state is ErrorFetchingJumbleDataState) {
            return CustomScaffold(
              body: Center(child: Text(errorMessage)),
            );
          }
          if (jumbleWordData != null) {
            return CustomScaffold(
              backgroundColor: Colors.white,
              appBar: CustomAppBar(
                title: 'Level ${jumbleWordData?.nextLevel?.toString()}',
                action: [
                  ValueListenableBuilder(
                    valueListenable: timeVal,
                    builder: (context, val, _) {
                      return TextWidget(
                        textContent: formattedTime,
                        tStyle: theme
                            .extension<TextStyleThemeExtension>()!
                            .regular16!
                            .copyWith(
                              color: Colors.black,
                            ),
                      );
                    },
                  ),
                  10.wGap,
                ],
              ),
              body: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Column(
                    children: [
                      DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: theme
                              .extension<CustomCardTheme>()!
                              .outLineDisableBorderGradient,
                        ),
                        child: Container(
                          height: 180.h,
                          margin: const EdgeInsets.all(1),
                          padding: EdgeInsets.symmetric(
                              horizontal: 5.w, vertical: 5.h),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  jumbleWordData?.imageUrl ?? '',
                                  width: 100,
                                  height: 140,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Column(
                                children: [
                                  SizedBox(
                                    height: 60.h,
                                    width: 200.w,
                                    child: TextWidget(
                                      textContent: '${jumbleWordData?.title}',
                                      tStyle: theme
                                          .extension<TextStyleThemeExtension>()!
                                          .bold16!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                      maxLines: 3,
                                      tAlign: TextAlign.left,
                                      overFlow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 105.h,
                                    width: 200.w,
                                    child: TextWidget(
                                      textContent:
                                          '${jumbleWordData?.description}',
                                      tStyle: theme
                                          .extension<TextStyleThemeExtension>()!
                                          .medium13!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                      maxLines: 5,
                                      tAlign: TextAlign.left,
                                      overFlow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      24.hGap,
                      ListView.separated(
                        shrinkWrap: true,
                        itemBuilder: (ctx, idx) {
                          if (idx % 2 == 0) {
                            return _buildLeftSideRow(theme, idx);
                          } else {
                            return _buildRightSideRow(theme, idx);
                          }
                        },
                        separatorBuilder: (ctx, idx) => 8.hGap,
                        itemCount: rows.length,
                      ),
                      24.hGap,
                      SizedBox(
                        height: 300.h,
                        child: GridView.builder(
                          itemCount: availableWords.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            childAspectRatio: 2.9,
                            crossAxisSpacing: 5,
                            mainAxisSpacing: 5,
                          ),
                          itemBuilder: (BuildContext context, int index) {
                            return GestureDetector(
                              onTap: !isTimesUp
                                  ? () {
                                      final word = availableWords[index];
                                      onWordTapped(word, jumbleWordData!);
                                    }
                                  : null,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    gradient: selectedWords
                                            .contains(availableWords[index])
                                        ? null
                                        : theme
                                            .extension<CustomCardTheme>()!
                                            .outLineDisableBorderGradient,
                                  ),
                                  child: Container(
                                    height: 44.h,
                                    width: 107.w,
                                    margin: const EdgeInsets.all(1),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: selectedWords
                                              .contains(availableWords[index])
                                          ? const Color(0xffD0CBBD)
                                          : Colors.white,
                                    ),
                                    child: TextWidget(
                                      textContent: availableWords[index],
                                      tStyle: theme
                                          .extension<TextStyleThemeExtension>()!
                                          .semiBold12!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const Spacer(),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              spreadRadius: 6,
                              blurRadius: 10,
                              offset: const Offset(
                                0,
                                3,
                              ),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(10),
                          gradient:
                              availableWords.length == selectedWords.length
                                  ? theme
                                      .extension<CustomCardTheme>()!
                                      .outLineBorderGradient
                                  : null,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(1.0),
                          child: CommonElevatedButton(
                            label: 'Check',
                            bgColor: Colors.white,
                            textColor: Colors.black,
                            isDisable: isResultsChecking,
                            labelTStyle:
                                availableWords.length == selectedWords.length
                                    ? const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      )
                                    : TextStyle(
                                        fontWeight: FontWeight.normal,
                                        color: theme.disabledColor,
                                        fontSize: 16,
                                      ),
                            onPressed: () {
                              if (availableWords.length ==
                                  selectedWords.length) {
                                List<Map<String, dynamic>> resultRows = [];
                                int idx = 1;
                                for (var i in rows) {
                                  resultRows.add({
                                    "rowNumber": idx++,
                                    "shloka": i.join(' ').trim(),
                                  });
                                }
                                print('result map $resultRows');
                                context.read<JumbleBloc>().add(
                                      CheckJumbleGameResultEvent(
                                        level: jumbleWordData!.nextLevel
                                            .toString(),
                                        languageCode: "en_US",
                                        shlokaRows: resultRows,
                                      ),
                                    );
                              }
                            },
                          ),
                        ),
                      ),
                      15.hGap,
                    ],
                  ),
                ),
              ),
            );
          }
          return const CustomScaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        },
      ),
    );
  }

  Row _buildRightSideRow(ThemeData theme, int rowIndex) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        10.wGap,
        Container(
          height: 45.h,
          width: 310.w,
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            image: const DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(
                AssetsPath.notePad,
              ),
            ),
          ),
          child: TextWidget(
            textContent: rows[rowIndex].join(' '),
            tStyle: theme
                .extension<TextStyleThemeExtension>()!
                .semiBold12!
                .copyWith(
                  color: Colors.black,
                ),
          ),
        ),
        10.wGap,
        TextWidget(
          textContent: '||',
          tStyle: theme
              .extension<TextStyleThemeExtension>()!
              .extraLight18!
              .copyWith(
                fontSize: 25,
                color: Colors.black,
              ),
        ),
      ],
    );
  }

  Row _buildLeftSideRow(ThemeData theme, int rowIndex) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        TextWidget(
          textContent: '||',
          tStyle: theme
              .extension<TextStyleThemeExtension>()!
              .extraLight18!
              .copyWith(
                fontSize: 25,
                color: Colors.black,
              ),
        ),
        10.wGap,
        Container(
          height: 45.h,
          width: 310.w,
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            image: const DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(
                AssetsPath.notePad,
              ),
            ),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: TextWidget(
              textContent: rows[rowIndex].join(' '),
              tStyle: theme
                  .extension<TextStyleThemeExtension>()!
                  .semiBold12!
                  .copyWith(
                    color: Colors.black,
                  ),
            ),
          ),
        ),
        10.wGap,
      ],
    );
  }
}
