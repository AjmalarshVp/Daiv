import 'dart:async';
import 'dart:math';
import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/spinning_screen/presentation/bloc/spinner_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../widget/spinning_widget.dart';
import '../widget/spinner_dialog.dart';

class BhagyaChakraSpinner extends StatefulWidget {
  const BhagyaChakraSpinner({Key? key}) : super(key: key);

  @override
  State<BhagyaChakraSpinner> createState() => _BhagyaChakraSpinnerState();
}

class _BhagyaChakraSpinnerState extends State<BhagyaChakraSpinner>
    with TickerProviderStateMixin {
  final ValueNotifier<int> _result = ValueNotifier<int>(0);
  late LuckyWheelController _wheelController;
  late SpinnerBloc _spinnerBloc;

  final List<String> petalTexts = [
    "You will have a good day",
    'You are lucky today',
    'You’ve earned 10 Mudras',
    'You’ve earned 15 Mudras',
    'Better Luck next time',
    'You’ve earned 50 Mudras',
  ];

  @override
  void initState() {
    super.initState();
    _wheelController = LuckyWheelController(
      vsync: this,
      totalParts: petalTexts.length,
      onRotationEnd: (idx) {
        _result.value = idx;
        if (petalTexts[_result.value] == "Better Luck next time") {
          SpinnerDialogBox.showFailureDialog(context);
        } else {
          SpinnerDialogBox.showWohDialog(
            context,
            value: petalTexts[_result.value],
          );
        }
      },
    );
    _spinnerBloc = SpinnerBloc();
  }

  void _startAndStopWheel() {
    _wheelController.reset();
    _wheelController.start();

    final randomDuration = Random().nextInt(1) + 1;
    print("..........seconds$randomDuration");

    Timer(Duration(seconds: 0), () {
      final stopIndex = Random().nextInt(petalTexts.length);
      _wheelController.stop(atIndex: stopIndex);
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocProvider(
      create: (context) => SpinnerBloc(),
      child: BlocListener<SpinnerBloc, SpinnerState>(
        listener: (context, state) {
          if (state is SpinnerValueState) {
            print("state.............${state.value}");
          }
        },
        child: Scaffold(
          appBar: CustomAppBar(
            title: "Bhagya Chakra",
            backGroundColor: Colors.white,
          ),
          body: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(
                      AssetsPath.bg,
                    ),
                    fit: BoxFit.cover)),
            alignment: Alignment.center,
            child: Stack(
              children: [
                Positioned(
                    top: 20,
                    left: 10,
                    child: GestureDetector(
                      onTap: () {
                        context.push(Routes.mudraHistoryScreen);
                      },
                      child: Image.asset(
                        AssetsPath.spinningCoin,
                        height: 50,
                        width: 59,
                        fit: BoxFit.contain,
                      ),
                    )),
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
                      children: [
                        // The spinning wheel
                        BhagyaChakraWheel(
                          controller: _wheelController,
                          onResult: (result) {
                            _result.value = result;
                          },
                          child: Image.asset('assets/images/wit_ce.png',
                              width: MediaQuery.of(context).size.width,
                              height: MediaQuery.of(context).size.height / 2),
                        ),
                        Positioned(
                          top: MediaQuery.of(context).size.height * 0.15,
                          right: 0,
                          left: 0,
                          child: Container(
                            // alignment: Alignment.centerLeft,
                            child: GestureDetector(
                              onTap: _startAndStopWheel,
                              // Start and stop the wheel
                              child: Image.asset(
                                'assets/images/Group 1686561294.png',
                                height: 160,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "The stars align in your favor today, bringing opportunities for growth. Stay open to change, and you’ll find yourself closer to your personal goals.",
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .extension<TextStyleThemeExtension>()
                          ?.medium20!
                          .copyWith(color: Colors.black54, fontSize: 14),
                    ),
                    // const SizedBox(height: 50),
                    Spacer(),
                    // Start button
                    GestureDetector(
                        onTap: _startAndStopWheel,
                        child: CommonElevatedButton(
                          label: "Lucky Spin",
                          width: size.width - 50,
                        )),
                    const SizedBox(height: 60),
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
