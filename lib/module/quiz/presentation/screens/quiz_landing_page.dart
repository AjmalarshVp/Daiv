import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/quiz/domain/quiz_repo_impl.dart';
import 'package:daiv/module/quiz/presentation/bloc/quiz_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class QuizLandingPage extends StatefulWidget {
  const QuizLandingPage({super.key});

  @override
  State<QuizLandingPage> createState() => _QuizLandingPageState();
}

class _QuizLandingPageState extends State<QuizLandingPage> {
  late QuizBloc _bloc;
  final ValueNotifier<double> height = ValueNotifier<double>(225.h);
  final ValueNotifier<bool> isVisible = ValueNotifier<bool>(false);

  @override
  void initState() {
    _bloc = QuizBloc(QuizRepoImpl())..add(GetQuestionsEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Prasanottari',
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                AssetsPath.bg,
              ),
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            children: [
              BlocProvider(
                create: (context) => _bloc,
                child: BlocListener<QuizBloc, QuizState>(
                  listener: (context, state) {
                    if (state is NoQuizForToday) {
                      height.value = 260.h;
                    }
                  },
                  child: ValueListenableBuilder(
                    valueListenable: height,
                    builder: (context, val, _) {
                      return GestureDetector(
                        onTap: () {
                          if (val == 260.h) {
                            isVisible.value = false;
                            height.value = 225.h;
                          } else {
                            height.value = 260.h;
                          }
                        },
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                              color: const Color(0xffF2CF66),
                              borderRadius: BorderRadius.circular(16)),
                          child: AnimatedContainer(
                            height: val,
                            onEnd: () {
                              if (val == 260.h) {
                                isVisible.value = true;
                              }
                            },
                            padding: const EdgeInsets.all(10),
                            duration: const Duration(milliseconds: 300),
                            decoration: BoxDecoration(
                                gradient: theme
                                    .extension<CustomCardTheme>()!
                                    .outLineBorderGradient,
                                borderRadius: BorderRadius.circular(16)),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        15.hGap,
                                        TextWidget(
                                          textContent: 'Daily Quiz',
                                          tStyle: theme
                                              .extension<
                                                  TextStyleThemeExtension>()!
                                              .bold28PrimaryColor!
                                              .copyWith(
                                                color: Colors.white,
                                              ),
                                        ),
                                        20.hGap,
                                        CommonElevatedButton(
                                          width: 80.w,
                                          height: 50.h,
                                          label: 'Join',
                                          bgColor: const Color(0xffFF9500),
                                          onPressed: () {
                                            if (val != 260.h) {
                                              context.push(Routes.quizScreen);
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                                    Image.asset(
                                      height: 180.h,
                                      AssetsPath.quizCard,
                                    )
                                  ],
                                ),
                                ValueListenableBuilder<bool>(
                                  valueListenable: isVisible,
                                  builder: (context, val, _) {
                                    if (val) {
                                      return TextWidget(
                                        tAlign: TextAlign.left,
                                        textContent:
                                            'Your quiz for today is complete.\nCome back tomorrow for a new challenge',
                                        tStyle: theme
                                            .extension<
                                                TextStyleThemeExtension>()!
                                            .bold14!
                                            .copyWith(
                                              color: Colors.white,
                                            ),
                                      );
                                    } else {
                                      return const SizedBox.shrink();
                                    }
                                  },
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
