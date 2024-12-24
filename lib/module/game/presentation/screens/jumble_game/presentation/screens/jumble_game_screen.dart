import 'dart:async';
import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/data/jumble_word_game_model.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/domain/jumble_game_repository_impl.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/presentation/bloc/jumble_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class JumbleGameScreen extends StatefulWidget {
  const JumbleGameScreen({super.key});

  @override
  State<JumbleGameScreen> createState() => _JumbleGameScreenState();
}

class _JumbleGameScreenState extends State<JumbleGameScreen> {
  List<String> sentence = [];
  final List<int> selectedWord = [];
  final ValueNotifier<double> timeVal = ValueNotifier<double>(30);
  final ValueNotifier<int> selection = ValueNotifier<int>(0);
  List<ValueNotifier<List<String>>> results = [];
  late Timer timer;

  String get formattedTime {
    int minutes = timeVal.value ~/ 60;
    int seconds = (timeVal.value % 60).toInt();
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  bool isTextOverflowing(String text, TextStyle style, double maxWidth) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxWidth);

    return textPainter.didExceedMaxLines;
  }

  removeLastWordIfMatches(
    List<String> input,
    List<String> input2,
    String word,
    int index,
  ) {
    if (input2.contains(word)) {
      int i = input2.lastIndexOf(word);
      input2.removeAt(i);

      results[index].value = input2;
    } else if (input.contains(word)) {
      int i = input.lastIndexOf(word);
      input.removeAt(i);

      results[index].value = input;
    }
  }

  @override
  void initState() {
    super.initState();
  }

  JumbleWordGameModel? jumbleWordData;
  bool isLoading = false;
  String errorMessage = "No game found. Please come back later";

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
            sentence.clear();
            sentence.addAll(jumbleWordData?.jumbledWords ?? []);
            for (var i in jumbleWordData?.rowIndexAndWordCounts ?? []) {
              results.add(ValueNotifier<List<String>>([]));
            }
            isLoading = false;
            timer = Timer.periodic(const Duration(seconds: 1), (_) {
              if (timeVal.value > 0) {
                timeVal.value--;
              }
            });
          }
          if (state is ErrorFetchingJumbleDataState) {
            isLoading = false;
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
                            return LeftSideLineRow(
                              theme: theme,
                              selection: selection,
                              result: results[idx],
                            );
                          } else {
                            return RightSideLineRow(
                              theme: theme,
                              selection: selection,
                              result: results[idx],
                            );
                          }
                        },
                        separatorBuilder: (ctx, idx) => 8.hGap,
                        itemCount: jumbleWordData?.rowCount?.toInt() ?? 0,
                      ),
                      24.hGap,
                      SizedBox(
                        height: 300.h,
                        child: ValueListenableBuilder(
                          valueListenable: selection,
                          builder: (context, value, _) {
                            return GridView.builder(
                              itemCount: sentence.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                childAspectRatio: 2.9,
                                crossAxisSpacing: 5,
                                mainAxisSpacing: 5,
                              ),
                              itemBuilder: (BuildContext context, int index) {
                                return GestureDetector(
                                  onTap: () {
                                    if (selectedWord.contains(index)) {
                                      selectedWord.remove(index);
                                      selection.value--;
                                    } else {
                                      selectedWord.add(index);
                                      selection.value++;
                                      List<String> val = [
                                        ...results[index].value,
                                        sentence[index]
                                      ];
                                      print('value is $val');
                                    }
                                    // if (selectedWord.contains(index)) {
                                    //   selectedWord.remove(index);
                                    //   selection.value--;
                                    //
                                    //   removeLastWordIfMatches(
                                    //     results[index].value,
                                    //     results[index].value,
                                    //     sentence[index],
                                    //     index,
                                    //   );
                                    // } else {
                                    //   selectedWord.add(index);
                                    //   selection.value++;
                                    //   List<String> val = [
                                    //     ...results[index].value,
                                    //     sentence[index]
                                    //   ];
                                    //   bool check = isTextOverflowing(
                                    //     val.join(' '),
                                    //     theme
                                    //         .extension<
                                    //             TextStyleThemeExtension>()!
                                    //         .semiBold12!
                                    //         .copyWith(color: Colors.black),
                                    //     310.w - 50,
                                    //   );
                                    //   if (!check) {
                                    //     results[index]
                                    //         .value
                                    //         .add(sentence[index]);
                                    //   } else {
                                    //     results[index]
                                    //         .value
                                    //         .add(sentence[index]);
                                    //   }
                                    // }
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        gradient: selectedWord.contains(index)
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
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          color: selectedWord.contains(index)
                                              ? const Color(0xffD0CBBD)
                                              : Colors.white,
                                        ),
                                        child: TextWidget(
                                          textContent: sentence[index],
                                          tStyle: theme
                                              .extension<
                                                  TextStyleThemeExtension>()!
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
                            );
                          },
                        ),
                      ),
                      const Spacer(),
                      ValueListenableBuilder(
                        valueListenable: selection,
                        builder: (context, val, _) {
                          return DecoratedBox(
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
                              gradient: sentence.length == selectedWord.length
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
                                labelTStyle:
                                    sentence.length == selectedWord.length
                                        ? const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          )
                                        : TextStyle(
                                            fontWeight: FontWeight.normal,
                                            color: theme.disabledColor,
                                            fontSize: 16,
                                          ),
                                onPressed: () {},
                              ),
                            ),
                          );
                        },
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
}

class LeftSideLineRow extends StatelessWidget {
  const LeftSideLineRow({
    super.key,
    required this.theme,
    required this.selection,
    required this.result,
  });

  final ThemeData theme;
  final ValueNotifier<int> selection;
  final ValueNotifier<List<String>> result;

  @override
  Widget build(BuildContext context) {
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
          alignment: Alignment.centerLeft,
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
          child: ValueListenableBuilder(
            valueListenable: selection,
            builder: (context, val, _) {
              return TextWidget(
                textContent: result.value.join(' '),
                tStyle: theme
                    .extension<TextStyleThemeExtension>()!
                    .semiBold12!
                    .copyWith(
                      color: Colors.black,
                    ),
              );
            },
          ),
        ),
        10.wGap,
      ],
    );
  }
}

class RightSideLineRow extends StatelessWidget {
  const RightSideLineRow({
    super.key,
    required this.theme,
    required this.selection,
    required this.result,
  });

  final ThemeData theme;
  final ValueNotifier<int> selection;
  final ValueNotifier<List<String>> result;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        10.wGap,
        Container(
          height: 45.h,
          width: 310.w,
          alignment: Alignment.centerLeft,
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
          child: ValueListenableBuilder(
            valueListenable: selection,
            builder: (context, val, _) {
              return TextWidget(
                textContent: result.value.join(' '),
                tStyle: theme
                    .extension<TextStyleThemeExtension>()!
                    .semiBold12!
                    .copyWith(
                      color: Colors.black,
                    ),
              );
            },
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
}
