import 'dart:async';

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/quiz/presentation/widgets/dialog_box.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final ValueNotifier<double> timeVal = ValueNotifier<double>(30);
  final ValueNotifier<String> answer = ValueNotifier<String>('0');
  late Timer _timer;

  String get formattedTime {
    int minutes = timeVal.value ~/ 60;
    int seconds = (timeVal.value % 60).toInt();
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void initState() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (timeVal.value > 0) {
        timeVal.value--;
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Quiz',
        action: [
          CustomSvgIcons(
            icon: SvgIcons.clockIcon,
          ),
          10.wGap,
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
              }),
          10.wGap,
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            24.hGap,
            Container(
              height: 230.h,
              margin: EdgeInsets.symmetric(horizontal: 15.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: const DecorationImage(
                  image: AssetImage(
                    AssetsPath.dome1Img,
                  ),
                  fit: BoxFit.fill,
                ),
              ),
            ),
            24.hGap,
            Container(
              height: 109.h,
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              decoration: const BoxDecoration(
                color: Color(0xffF3F1EB),
              ),
              child: TextWidget(
                tAlign: TextAlign.left,
                textContent:
                    'Question 1/5: What is the largest country in the world by land area?',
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
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            QuizDialogBox.showWellPlayedDialog(context);
                            // answer.value = index.toString();
                          },
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                gradient: (index.toString() == val)
                                    ? null
                                    : theme
                                        .extension<CustomCardTheme>()!
                                        .outLineDisableBorderGradient,
                                color: (index.toString() == val)
                                    ? const Color(
                                        0xff47B881) //   Color(0xffF64C4C) for wrong answer
                                    : null),
                            child: Container(
                              height: 56.h,
                              alignment: Alignment.centerLeft,
                              margin: const EdgeInsets.all(1),
                              padding: EdgeInsets.symmetric(horizontal: 5.w),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: (val == index.toString())
                                    ? const Color(
                                        0xff47B881) // Color(0xffF64C4C) for wrong answer
                                    : Colors.white,
                              ),
                              child: TextWidget(
                                tAlign: TextAlign.left,
                                textContent: 'A. Gujarat',
                                tStyle: theme
                                    .extension<TextStyleThemeExtension>()!
                                    .regular16!
                                    .copyWith(
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return 5.hGap;
                      },
                    );
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
