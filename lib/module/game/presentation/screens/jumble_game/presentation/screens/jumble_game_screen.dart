import 'dart:async';

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class JumbleGameScreen extends StatefulWidget {
  const JumbleGameScreen({super.key});

  @override
  State<JumbleGameScreen> createState() => _JumbleGameScreenState();
}

class _JumbleGameScreenState extends State<JumbleGameScreen> {
  List<String> sentance = [
    'Bhaja',
    'Madhumate',
    'Govindam',
    'Govindam',
    'Bhaja',
    'Bhaja',
    'Govindam',
  ];
  final List<int> selectedWord = [];
  final ValueNotifier<double> timeVal = ValueNotifier<double>(30);
  final ValueNotifier<String> selection = ValueNotifier<String>('');
  final ValueNotifier<String> result = ValueNotifier<String>('');
  late Timer _timer;

  String get formattedTime {
    int minutes = timeVal.value ~/ 60;
    int seconds = (timeVal.value % 60).toInt();
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  bool isTextOverflowing(String text, TextStyle style, double maxWidth) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: 1, // Adjust for multi-line checks
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxWidth);

    return textPainter.didExceedMaxLines;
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
        title: 'Level 1',
        action: [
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
              16.hGap,
              DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: theme
                      .extension<CustomCardTheme>()!
                      .outLineDisableBorderGradient,
                ),
                child: Container(
                  height: 176.h,
                  margin: const EdgeInsets.all(1),
                  padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        AssetsPath.dome1Img,
                      ),
                      Column(
                        children: [
                          SizedBox(
                            height: 60.h,
                            width: 200.w,
                            child: TextWidget(
                              textContent:
                                  'Build the Shloka from the Words Below',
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
                                  'The essence of this shloka is a call to focus on devotion to Lord Vishnu (Govinda) and prioritize spiritual growth over material pursuits.',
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
              Row(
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
                  Container(
                    height: 35.h,
                    width: 323.w,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                          AssetsPath.notePad,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              8.hGap,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: 35.h,
                    width: 323.w,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                          AssetsPath.notePad,
                        ),
                      ),
                    ),
                  ),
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
              ),
              24.hGap,
              SizedBox(
                height: 300.h,
                child: ValueListenableBuilder(
                  valueListenable: selection,
                  builder: (context, val, _) {
                    return GridView.builder(
                      itemCount: sentance.length,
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
                              selection.value = '';
                              // result.value
                              //     .replaceFirst(' ${sentance[index]}', '');
                            } else {
                              selectedWord.add(index);
                              selection.value = index.toString();
                              result.value += ' ${sentance[index]}';
                            }
                            print(
                                '|-------------------------------------------------------|');
                            print('${result.value}');
                            print(
                                '|-------------------------------------------------------|');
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
                                  borderRadius: BorderRadius.circular(12),
                                  color: selectedWord.contains(index)
                                      ? const Color(0xffD0CBBD)
                                      : Colors.white,
                                ),
                                child: TextWidget(
                                  textContent: sentance[index],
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
                    );
                  },
                ),
              ),
              const Spacer(),
              CommonElevatedButton(
                label: 'Check',
                onPressed: () {
                  List<String> newSen = [];
                  for (var action in selectedWord) {
                    newSen.add(sentance[action]);
                  }
                  String result = newSen.join('');
                  bool check = isTextOverflowing(
                      result,
                      theme
                          .extension<TextStyleThemeExtension>()!
                          .semiBold12!
                          .copyWith(color: Colors.black),
                      323.w);
                  print(
                      '|-------------------------------------------------------|');
                  print(
                      '|-------------            $check           ------------------|');
                  print(
                      '|-------------------------------------------------------|');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
