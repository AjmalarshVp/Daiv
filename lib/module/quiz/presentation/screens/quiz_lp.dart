import 'dart:async';

import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/quiz/domain/quiz_repo_impl.dart';
import 'package:daiv/module/quiz/presentation/bloc/quiz_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../common_import.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/constants/assets_path.dart';
import '../../../../utils/constants/routes_name.dart';
import '../widgets/dialog_box.dart';

class QuizLp extends StatefulWidget {
  const QuizLp({super.key});

  @override
  State<QuizLp> createState() => _QuizLpState();
}

class _QuizLpState extends State<QuizLp> {
  late QuizBloc _quizBloc;
  late Timer _timer;
  String _countdownText = '';

  @override
  void initState() {
    super.initState();
    _quizBloc = QuizBloc(QuizRepoImpl())..add(GetQuestionsEvent());
  }

  String getCountdownToNextMidnight() {
    // Get the current date and time
    DateTime now = DateTime.now();

    // Calculate the next day's date at 12:00 AM
    DateTime nextMidnight = DateTime(now.year, now.month, now.day + 1);

    // Calculate the remaining time as a Duration
    Duration countdown = nextMidnight.difference(now);

    // Extract hours, minutes, and seconds
    int hours = countdown.inHours;
    int minutes = countdown.inMinutes % 60;
    int seconds = countdown.inSeconds % 60;

    // Return the formatted string
    return '${hours.toString().padLeft(2, '0')}h:${minutes.toString().padLeft(2, '0')}m:${seconds.toString().padLeft(2, '0')}s';
  }

  void _startCountdown() {
    _updateCountdown(); // Set the initial countdown value
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _updateCountdown();
      });
    });
  }

  void _updateCountdown() {
    DateTime now = DateTime.now();
    DateTime nextMidnight = DateTime(now.year, now.month, now.day + 1);
    Duration countdown = nextMidnight.difference(now);

    int hours = countdown.inHours;
    int minutes = countdown.inMinutes % 60;
    int seconds = countdown.inSeconds % 60;

    _countdownText =
        '${hours.toString().padLeft(2, '0')}h:${minutes.toString().padLeft(2, '0')}m:${seconds.toString().padLeft(2, '0')}s';
  }



  @override
  void dispose() {
    super.dispose();
    _timer.cancel();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      appBar: CustomAppBar(title: appLocalization.quiz),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          // decoration: BoxDecoration(
          //   image: DecorationImage(
          //     image: AssetImage(
          //       AssetsPath.bg,
          //     ),
          //     fit: BoxFit.fill,
          //   ),
          // ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              40.hGap,
              Image.asset(AssetsPath.quizLp),
              36.hGap,
              Text(
                appLocalization.quizTheBrainBattle,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff0D0C11),
                ),
              ),
              24.hGap,
              SizedBox(
                width: 263.w,
                child: Text(
                  '"${appLocalization.testYourKnowledge}"',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xff2C2C39),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              // CommonElevatedButton(
              //   width: double.maxFinite,
              //   height: 50,
              //   label: appLocalization.playNow,
              //   onPressed: () {
              //     context.push(Routes.quizScreen).then(
              //           (v) => _quizBloc.add(GetQuestionsEvent()),
              //     );
              //     // QuizDialogBox.showWohDialog(context,4,4 );
              //   },
              // ),

              30.hGap,
              const Spacer(),
              BlocProvider<QuizBloc>(
                create: (context) => _quizBloc,
                child: BlocConsumer<QuizBloc, QuizState>(
                  listener: (context, state) {
                    if (state is NoQuizForToday) {




                      _startCountdown();


                    }
                  },
                  builder: (context, state) {
                    if (state is NoQuizForToday) {
                      return Container(
                        width: MediaQuery.sizeOf(context).width,
                        color: Colors.white,
                        padding: EdgeInsets.all(12),
                        alignment: Alignment.center,
                        child: Column(
                          children: [
                            Text(
                              appLocalization.comeBackForNextQuiz,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            35.hGap,
                            CommonElevatedButton(
                              label: _countdownText,
                            ),
                          ],
                        ),
                      );
                    } else if (state is QuestionsState && state.totalQues > 0) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: CommonElevatedButton(
                          width: double.maxFinite,
                          height: 50,
                          label: appLocalization.playNow,
                          onPressed: () {
                            context.push(Routes.quizScreen).then(
                                  (v) => _quizBloc.add(GetQuestionsEvent()),
                                );
                          },
                        ),
                      );
                    }
                    return const Center(child: CircularProgressIndicator());
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
