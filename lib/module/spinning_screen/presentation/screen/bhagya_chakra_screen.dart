import 'dart:async';
import 'dart:math';
import 'dart:ui';

import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/spinning_screen/domain/BhagyaChakraRepoImpl.dart';
import 'package:daiv/module/spinning_screen/presentation/bloc/spinner_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../widget/spinner_dialog.dart';
import '../widget/spinning_widget.dart';

class BhagyaChakraSpinner extends StatefulWidget {
  const BhagyaChakraSpinner({super.key});

  @override
  State<BhagyaChakraSpinner> createState() => _BhagyaChakraSpinnerState();
}

class _BhagyaChakraSpinnerState extends State<BhagyaChakraSpinner>
    with TickerProviderStateMixin {
  final ValueNotifier<int> _result = ValueNotifier<int>(0);
  late LuckyWheelController _wheelController;
  late SpinnerBloc _spinnerBloc;
  bool isPlayed = false;
  bool _isWheelStarted = false;

  final ValueNotifier<String> leftTime = ValueNotifier<String>('00:00:00');

  Timer? timer;

  void startCountdown() {
    String decrementTime(String time) {
      List<String> parts = time.split(':');
      int hours = int.parse(parts[0].replaceAll('h', ''));
      int minutes = int.parse(parts[1].replaceAll('m', ''));
      int seconds = int.parse(parts[2].replaceAll('s', ''));

      if (seconds > 0) {
        seconds--;
      } else {
        if (minutes > 0) {
          minutes--;
          seconds = 59;
        } else {
          if (hours > 0) {
            hours--;
            minutes = 59;
            seconds = 59;
          } else {
            timer?.cancel();
            return "00h:00m:00s";
          }
        }
      }
      return '${hours.toString().padLeft(2, '0')}h:${minutes.toString().padLeft(2, '0')}m:${seconds.toString().padLeft(2, '0')}s';
    }

    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      leftTime.value = decrementTime(leftTime.value);
    });
  }

  final List<String> petalTexts = [
    "",
    '',
    "",
    "",
    '',
    '',
  ];

  @override
  void initState() {
    super.initState();

    _wheelController = LuckyWheelController(
      vsync: this,
      totalParts: petalTexts.length,
      onRotationEnd: (idx) {
        _result.value = idx;

        // Guard condition: Ensure the list is not empty and the index is valid
        if (petalTexts.isEmpty || idx >= petalTexts.length) return;

        if (petalTexts[_result.value] == "Better Luck next time") {
          SpinnerDialogBox.showFailureDialog(context);
          setState(() {
            isPlayed = true;
          });
        } else {
          SpinnerDialogBox.showWohDialog(
            context,
            value: petalTexts[_result.value],
          );
          setState(() {
            isPlayed = true;
          });
        }
        _spinnerBloc.add(PostBhagyaPoints(id: idx));
      },
    );

    _spinnerBloc = SpinnerBloc(BhagyaChakraRepoImpl())..add(GetBhagyaEvent());
  }

  void _startAndStopWheel() {
    _isWheelStarted = true;

    if (petalTexts.isEmpty) {
      print("Warning: petalTexts is empty. Cannot start wheel.");
      return;
    }

    _wheelController.reset();
    _wheelController.start();

    final randomDuration = Random().nextInt(1) + 1;
    print("..........seconds$randomDuration");

    Timer(const Duration(seconds: 0), () {
      final stopIndex = Random().nextInt(petalTexts.length);
      _wheelController.stop(atIndex: stopIndex);
    });
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    TextStyle getBlurryTextStyle(TextStyle baseStyle, bool isHighlighted) {
      return baseStyle.copyWith(
        color: isHighlighted ? Colors.black : Colors.black.withOpacity(0.01),
        shadows: const [
          Shadow(
            blurRadius: 5.0,
            color: Colors.black54,
            offset: Offset(2, 2),
          ),
          Shadow(
            blurRadius: 25.0,
            color: Colors.black54,
            offset: Offset(-2, -2),
          ),
        ],
      );
    }

    //before the spin for only state 0
    TextStyle blurryTextStyle(TextStyle baseStyle) {
      return baseStyle.copyWith(
        color: Colors.black.withOpacity(0.01), // Always blurred initially
        shadows: const [
          Shadow(
            blurRadius: 5.0,
            color: Colors.black54,
            offset: Offset(2, 2),
          ),
          Shadow(
            blurRadius: 25.0,
            color: Colors.black54,
            offset: Offset(-2, -2),
          ),
        ],
      );
    }

    return BlocProvider(
      create: (context) => _spinnerBloc,
      child: BlocListener<SpinnerBloc, SpinnerState>(
        listener: (context, state) {
          if (state is ShowBhagyaState) {
            if (state.data.isNotEmpty) {
              // Add data to petalTexts only if it isn't already populated
              petalTexts.clear();
              if (petalTexts.isEmpty) {
                for (var action in state.data) {
                  petalTexts.add(action.name);
                }
                isPlayed = state.played;
                leftTime.value = state.timeLeft.replaceAllMapped(
                  RegExp(r'(\d{2}):(\d{2}):(\d{2})'),
                  (match) => "${match[1]}h:${match[2]}m:${match[3]}s",
                );
                startCountdown();
                setState(() {});
              }
            }
          }
        },
        child: Scaffold(
          appBar: CustomAppBar(
            title: appLocalization.bhagyaChakra,
            backGroundColor: Colors.white,
            notificationIcon: true,
          ),
          body: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            color: Colors.white,
            // decoration: const BoxDecoration(
            //   image: DecorationImage(
            //     image: AssetImage(
            //       AssetsPath.bg,
            //     ),
            //     fit: BoxFit.cover,
            //   ),
            // ),
            alignment: Alignment.center,
            child: Stack(
              children: [
                Positioned(
                  top: 20,
                  left: 10,
                  child: GestureDetector(
                    onTap: () {
                      context.push(Routes.mudrasReportScreen);
                    },
                    child: Image.asset(
                      AssetsPath.spinningCoin,
                      height: 50,
                      width: 59,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // AnimatedBuilder(
                    //   animation: _result,
                    //   builder: (context, child) => Text(
                    //     petalTexts[_result.value],
                    //     style: const TextStyle(
                    //         fontWeight: FontWeight.bold,
                    //         color: Colors.black,
                    //         fontSize: 10),
                    //   ),
                    // ),

                    const SizedBox(height: 50),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        GestureDetector(
                          // onTap: _startAndStopWheel,
                          // Start and stop the wheel
                          child: Image.asset(
                            'assets/images/wit_ce.png',
                            height: 390.w,
                          ),
                        ),

                        if (petalTexts.length >= 6 &&
                            petalTexts[0].isNotEmpty &&
                            petalTexts[1].isNotEmpty &&
                            petalTexts[2].isNotEmpty &&
                            petalTexts[3].isNotEmpty &&
                            petalTexts[4].isNotEmpty &&
                            petalTexts[5].isNotEmpty) ...[
                          // Positioned(
                          //   top: 80.h,
                          //   left: 125.w,
                          //   child: SizedBox(
                          //     width: 90.w,
                          //     height: 50.h,
                          //     child: Stack(
                          //       children: [
                          //         if (_result.value != 0)
                          //           BackdropFilter(
                          //             filter: ImageFilter.blur(
                          //                 sigmaX: 5.0, sigmaY: 5.0),
                          //             child: Container(
                          //               color: Colors.black.withOpacity(0.1),
                          //             ),
                          //           ),
                          //         Center(
                          //           child: TextWidget(
                          //             textContent: petalTexts[0],
                          //             maxLines: 3,
                          //             tAlign: TextAlign.center,
                          //             overFlow: TextOverflow.ellipsis,
                          //             tStyle: _isWheelStarted
                          //                 ? getBlurryTextStyle(
                          //                     style.regular9!,
                          //                     _result.value ==
                          //                         0) // After wheel starts
                          //                 : blurryTextStyle(style
                          //                     .regular9!), // Initially blurred
                          //           ),
                          //         ),
                          //       ],
                          //     ),
                          //   ),
                          // ),
                          Positioned(
                            top: 80.h,
                            left: 125.w,
                            child: SizedBox(
                              width: 90.w,
                              height: 50.h,
                              child: Stack(
                                children: [
                                  // Add blur ONLY if the result is not 0 after the spin

                                  Center(
                                    child: TextWidget(
                                      textContent: petalTexts[0],
                                      maxLines: 3,
                                      tAlign: TextAlign.center,
                                      overFlow: TextOverflow.ellipsis,

                                      // Correct style logic
                                      tStyle: !_isWheelStarted
                                          ? blurryTextStyle(style.regular9!) // Blur before spin starts
                                          : (_result.value == 0
                                          ? style.regular9! // Show clear text if result is 0
                                          : getBlurryTextStyle(style.regular9!, false)), // Otherwise blur
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),




                          Positioned(
                            top: 138.h,
                            right: 30.w,
                            child: Transform.rotate(
                              angle: 45,
                              child: SizedBox(
                                width: 90.w,
                                height: 50.h,
                                child: TextWidget(
                                  textContent: petalTexts[1],
                                  maxLines: 3,
                                  tAlign: TextAlign.center,
                                  overFlow: TextOverflow.ellipsis,
                                  tStyle: getBlurryTextStyle(
                                      style.regular9!, _result.value == 1),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 255.h,
                            right: 30.w,
                            child: Transform.rotate(
                              angle: 200,
                              child: SizedBox(
                                width: 90.w,
                                height: 50.h,
                                child: TextWidget(
                                  textContent: petalTexts[2],
                                  maxLines: 3,
                                  tAlign: TextAlign.center,
                                  overFlow: TextOverflow.ellipsis,
                                  tStyle: getBlurryTextStyle(
                                      style.regular9!, _result.value == 2),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 63.h,
                            child: SizedBox(
                              width: 90.w,
                              height: 50.h,
                              child: TextWidget(
                                textContent: petalTexts[3],
                                maxLines: 3,
                                tAlign: TextAlign.center,
                                overFlow: TextOverflow.ellipsis,
                                tStyle: getBlurryTextStyle(
                                    style.regular9!, _result.value == 3),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 260.h,
                            left: 32.w,
                            child: Transform.rotate(
                              angle: -200,
                              child: SizedBox(
                                width: 90.w,
                                height: 50.h,
                                child: TextWidget(
                                  textContent: petalTexts[4],
                                  maxLines: 3,
                                  tAlign: TextAlign.center,
                                  overFlow: TextOverflow.ellipsis,
                                  tStyle: getBlurryTextStyle(
                                      style.regular9!, _result.value == 4),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 140.h,
                            left: 40.w,
                            child: Transform.rotate(
                              angle: -45,
                              child: SizedBox(
                                width: 90.w,
                                height: 50.h,
                                child: TextWidget(
                                  textContent: petalTexts[5],
                                  maxLines: 3,
                                  tAlign: TextAlign.center,
                                  overFlow: TextOverflow.ellipsis,
                                  tStyle: getBlurryTextStyle(
                                      style.regular9!, _result.value == 5),
                                ),
                              ),
                            ),
                          ),
                        ],
                        // The spinning wheel
                        BhagyaChakraWheel(
                          controller: _wheelController,
                          onResult: (result) {
                            _result.value = result;
                          },
                          child: Image.asset(
                            'assets/images/Group 1686561294.png',
                            height: 160,
                          ),
                          // child: Image.asset('assets/images/wit_ce.png',
                          //     width: MediaQuery.of(context).size.width,
                          //     height: MediaQuery.of(context).size.height / 2),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical:
                              8.0), // Adjust the padding as per your needs
                      child: Text(
                        appLocalization.starsAlignFavor,
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .extension<TextStyleThemeExtension>()
                            ?.medium20!
                            .copyWith(color: Colors.black54, fontSize: 14),
                      ),
                    ),

                    // const SizedBox(height: 50),
                    const Spacer(),

///test with out timing
//               CommonElevatedButton(
//                 label:
//                 appLocalization.luckySpin,
//                 width: size.width - 50,
//                 onPressed: _startAndStopWheel,
//               ),


                    if (isPlayed)
                      TextWidget(
                        textContent: appLocalization.nextSpinIn,
                        tStyle: style.medium14Black!.copyWith(
                          color: Colors.black,
                        ),
                      ),
                    20.hGap,
                    // Start button
                    GestureDetector(
                      onTap: isPlayed ? () {} : _startAndStopWheel,
                      child: ValueListenableBuilder<String>(
                          valueListenable: leftTime,
                          builder: (context, time, _) {
                            return CommonElevatedButton(
                              label:
                                  isPlayed ? time : appLocalization.luckySpin,
                              width: size.width - 50,
                            );
                          }),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
