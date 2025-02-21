import 'dart:async';

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/quiz/domain/quiz_repo_impl.dart';
import 'package:daiv/module/quiz/presentation/bloc/quiz_bloc.dart';
import 'package:daiv/module/quiz/presentation/widgets/dialog_box.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late QuizBloc _bloc;
  final ValueNotifier<double> timeVal = ValueNotifier<double>(30);
  final ValueNotifier<String> answer = ValueNotifier<String>('');
  Timer? _timer;

  String get formattedTime {
    int minutes = timeVal.value ~/ 60;
    int seconds = (timeVal.value % 60).toInt();
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void initState() {
    _bloc = QuizBloc(QuizRepoImpl())..add(GetQuestionsEvent());
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _timer?.cancel();
  }

  void _startTimer() {
    if (_timer != null && _timer!.isActive) {
      _timer?.cancel();
    }
    timeVal.value = 30.0;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (timeVal.value > 0) {
        timeVal.value--;
      } else {
        if (_timer != null && _timer!.isActive) {
          _timer?.cancel();
        }
      }
    });
  }

  List<String> alphabet = ["A", "B", "C", "D", "E", "F"];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: appLocalization.quiz,
        action: [
          CustomSvgIcons(
            icon: SvgIcons.clockIcon,
          ),
          10.wGap,
          ValueListenableBuilder(
            valueListenable: timeVal,
            builder: (context, val, _) {
              if (val == 0) {
                _bloc.add(
                    NextQuestionEvent(ans: '', queId: 0, continuePost: false));
              }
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
        child: BlocProvider(
          create: (context) => _bloc,
          child: BlocConsumer<QuizBloc, QuizState>(
            listenWhen: (pre, cur) {
              return (cur is ResultState);
            },
            listener: (context, state) {
              print('state is $state');
              if (state is ResultState) {
                print('corr ans -> ${state.correctAnswer}');
                print('total ques -> ${state.totalQuestion}');
                print('curr idx -> ${state.currQuestionIdx}');
                if (state.correctAnswer == state.totalQuestion) {
                  QuizDialogBox.showWohDialog(context);
                }
                if (state.correctAnswer == 1) {
                  QuizDialogBox.showWellPlayedDialog(context);
                }
                if (state.correctAnswer == 0) {
                  QuizDialogBox.showFailureDialog(context);
                }
                if (state.correctAnswer == 2) {
                  QuizDialogBox.showNiceJobDialog(context);
                }
              }
            },
            builder: (context, state) {
              print('builder state is $state');
              answer.value = '';
              if (state is QuestionsState) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _startTimer();
                });
                return Column(
                  children: [
                    24.hGap,
                    Container(
                      height: 230.h,
                      margin: EdgeInsets.symmetric(horizontal: 15.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: NetworkImage(
                            state.question.image?.filePath ?? '',
                          ),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    24.hGap,
                    Container(
                      height: 119.h,
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      decoration: const BoxDecoration(
                        color: Color(0xffF3F1EB),
                      ),
                      child: TextWidget(
                        tAlign: TextAlign.left,
                        textContent:
                            'Question ${state.index + 1}/${state.totalQues}: ${state.question.question}',
                        tStyle: theme
                            .extension<TextStyleThemeExtension>()!
                            .bold18!
                            .copyWith(
                              color: Colors.black,
                            ),
                      ),
                    ),
                    24.hGap,
                    Container(
                      height: 300.h,
                      margin: EdgeInsets.symmetric(horizontal: 15.w),
                      child: ValueListenableBuilder(
                          valueListenable: answer,
                          builder: (context, val, _) {
                            return ListView.separated(
                              itemCount: state.question.options.length,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    // QuizDialogBox.showWellPlayedDialog(context);
                                    answer.value =
                                        state.question.options[index];

                                    Future.delayed(
                                            const Duration(milliseconds: 300))
                                        .whenComplete(() {
                                      _bloc.add(NextQuestionEvent(
                                        ans: state.question.options[index],
                                        queId: state.question.id ?? -1,
                                      ));
                                    });
                                  },
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      gradient: (val == state.question.answer)
                                          ? null
                                          : theme
                                              .extension<CustomCardTheme>()!
                                              .outLineDisableBorderGradient,
                                    ),
                                    child: Container(
                                      height: 56.h,
                                      alignment: Alignment.centerLeft,
                                      margin: const EdgeInsets.all(1),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 5.w),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: (val ==
                                                state.question.options[index])
                                            ? (state.question.options[index] ==
                                                    state.question.answer)
                                                ? const Color(0xff47B881)
                                                : const Color(0xffF64C4C)
                                            : Colors.white,
                                      ),
                                      child: Row(
                                        children: [
                                          TextWidget(
                                            tAlign: TextAlign.left,
                                            textContent: "${alphabet[index]}. ",
                                            tStyle: theme
                                                .extension<
                                                    TextStyleThemeExtension>()!
                                                .regular16!
                                                .copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.bold),
                                          ),
                                          const SizedBox(
                                            width: 20,
                                          ),
                                          TextWidget(
                                            tAlign: TextAlign.left,
                                            textContent:
                                                state.question.options[index],
                                            tStyle: theme
                                                .extension<
                                                    TextStyleThemeExtension>()!
                                                .regular16!
                                                .copyWith(
                                                  color: Colors.black,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                return 5.hGap;
                              },
                            );
                          }),
                    ),
                  ],
                );
              } else if (state is NoQuizForToday) {
                return Center(child: Text(appLocalization.noQuizForToday));
              } else if (state is ResultState) {
                return const Center(
                    child: Text(
                        'No quiz for today!. You have completed today\'s quiz'));
              } else {
                return const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                  ],
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
