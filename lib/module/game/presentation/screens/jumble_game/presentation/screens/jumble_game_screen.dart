import 'dart:async';
import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_result_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_word_game_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/domain/jumble_game_repository_impl.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/presentation/bloc/jumble_bloc.dart';
import 'package:daiv/module/game/presentation/widgets/game_dialog_box.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class JumbleGameScreen extends StatefulWidget {
  const JumbleGameScreen({super.key});

  @override
  State<JumbleGameScreen> createState() => _JumbleGameScreenState();
}

class _JumbleGameScreenState extends State<JumbleGameScreen> {
  List<String> availableWords = [];
  List<List<WordSelection>> rows = [];
  Set<int> selectedWordIndices = {};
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

  void onWordTapped(int index, String word, JumbleWordGameModel data) {
    setState(() {
      if (selectedWordIndices.contains(index)) {
        // Remove the specific word occurrence
        selectedWordIndices.remove(index);
        for (var row in rows) {
          print('row $row');
          int wordIndex =
              row.indexWhere((w) => w.word == word && w.index == index);
          if (wordIndex != -1) {
            row.removeAt(wordIndex);
          }
        }
      } else {
        // Add word to first available row
        for (int i = 0; i < rows.length; i++) {
          if (rows[i].length <
              data.rowIndexAndWordCounts[i].wordCount!.toInt()) {
            rows[i].add(WordSelection(word: word, index: index));
            selectedWordIndices.add(index);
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
    final appLocalization = AppLocalizations.of(context)!;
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
                  GameDialogBox.showFailureDialog(
                    context,
                    buttonName: appLocalization.tryAgain,
                    desc: appLocalization.timeIsUp,
                    onTap: () {
                      context.pop();
                      context.pop();
                    },
                  );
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
              if (jumbleGameResult!.currentAttemptSuccessful!) {
                GameDialogBox.showWohDialog(context,
                    desc: appLocalization.congratsLevelledUp,
                    buttonName: appLocalization.goToLevels, onTap: () {
                  context.pop();
                  context.pop();
                }, coins: jumbleGameResult!.pointsEarned?.toInt() ?? 0);
              } else {
                GameDialogBox.showFailureDialog(context,
                    buttonName: appLocalization.tryAgain,
                    desc: appLocalization.tryAgainMakeItCount, onTap: () {
                  context.pop();
                  context.pop();
                });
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
                title:
                    '${appLocalization.level} ${jumbleWordData?.nextLevel?.toString()}',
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
                                      onWordTapped(
                                          index, word, jumbleWordData!);
                                    }
                                  : null,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    gradient:
                                        selectedWordIndices.contains(index)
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
                                      color: selectedWordIndices.contains(index)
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
                          gradient: availableWords.length ==
                                  selectedWordIndices.length
                              ? theme
                                  .extension<CustomCardTheme>()!
                                  .outLineBorderGradient
                              : null,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(1.0),
                          child: CommonElevatedButton(
                            label: appLocalization.check,
                            bgColor: Colors.white,
                            textColor: availableWords.length ==
                                    selectedWordIndices.length
                                ? Colors.black
                                : const Color(0xffACAEC3),
                            isDisable: isResultsChecking,
                            labelTStyle: availableWords.length ==
                                    selectedWordIndices.length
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
                                  selectedWordIndices.length) {
                                List<Map<String, dynamic>> resultRows = [];
                                int idx = 1;
                                for (var i in rows) {
                                  resultRows.add({
                                    "rowNumber": idx++,
                                    "shloka": i
                                        .map((wordSelection) =>
                                            wordSelection.word)
                                        .join('&')
                                        .trim(),
                                  });
                                }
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
            textContent: rows[rowIndex]
                .map((wordSelection) => wordSelection.word)
                .join(' '),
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
              textContent: rows[rowIndex]
                  .map((wordSelection) => wordSelection.word)
                  .join(' '),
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

class WordSelection {
  final String word;
  final int index;

  WordSelection({required this.word, required this.index});

  @override
  String toString() {
    return 'WORD -> $word, INDEX -> $index';
  }
}
