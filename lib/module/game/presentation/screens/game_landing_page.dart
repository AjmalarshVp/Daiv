import 'dart:async';
import 'dart:math';
import 'dart:ui';

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/game/domain/game_repo_impl.dart';
import 'package:daiv/module/game/presentation/bloc/game_bloc.dart';
import 'package:daiv/module/game/presentation/widgets/card_button.dart';
import 'package:daiv/module/game/presentation/widgets/card_gradient_border.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

class GameLandingPage extends StatefulWidget {
  const GameLandingPage({super.key});

  @override
  State<GameLandingPage> createState() => _GameLandingPageState();
}

class _GameLandingPageState extends State<GameLandingPage> {
  late GameBloc _bloc;
  late ProfileBloc _profileBloc;

  bool colorPatter = false;

  final ValueNotifier<double> rotations = ValueNotifier<double>(0.0);
  final ValueNotifier<String> earnedMudras = ValueNotifier<String>('');
  StreamController<int> controller = StreamController<int>();
  late Timer _timer;
  String _countdownText = '';

  final Map<int, double> data = {
    0: 0.0,
    10: 30.0,
    15: 60.0,
    20: 90.0,
    25: 120.0,
    30: 150.0,
    35: 180.0,
    40: 210.0,
    45: 240.0,
    50: 270.0,
    55: 300.0,
    60: 330.0,
  };

  List newData = [0, 10, 15, 20, 25, 30, 35, 40, 45, 50, 55, 60];

  void animateRotation(ValueNotifier<double> rotationNotifier,
      Duration duration, int stopValue, int totalRotation) {
    double currentRotation = 0.0;
    int rotationTime = totalRotation;
    const int steps = 360; // Divide the animation into 360 steps
    final interval = duration.inMilliseconds ~/ steps;

    Timer.periodic(Duration(milliseconds: interval), (timer) {
      currentRotation += 1.0;
      if (currentRotation > 360.0) {
        currentRotation = 0.0;
        if (rotationTime > 0) {
          rotationTime--;
        }
      }

      rotationNotifier.value = currentRotation % 360;

      if (currentRotation == data[stopValue] && rotationTime == 0) {
        timer.cancel(); // Stop after completing 360 degrees
        _profileBloc.add(GetAllCoinsEvent());
      }
    });
  }

  Color getColor() {
    colorPatter = !colorPatter;

    if (colorPatter) {
      return const Color(0xffF5D1A0);
    } else {
      return const Color(0xff8C5E26);
    }
  }

  @override
  void initState() {
    _bloc = GameBloc(GameRepoImpl())..add(GetAllLuckPoints());
    _profileBloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(GetAllCoinsEvent());
    super.initState();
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
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: appLocalization.funZone,
        // titleStyle: style.medium11?.copyWith(
        //   // color: Colors.white,
        // ),
        action: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 36,
              width: 160,
              decoration: const BoxDecoration(color: Color(0xFFFFFFFF)),
              child: BlocProvider(
                create: (context) => _profileBloc,
                child: BlocBuilder<ProfileBloc, ProfileState>(
                  builder: (context, state) {
                    int mudras = 0;
                    if (state is AllCoinsFetchedState) {
                      mudras = state.coins.totalPointsEarned?.toInt() ?? 0;
                    }
                    return Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Text(
                            "${appLocalization.coins}: $mudras",
                            style: const TextStyle(
                              color: Color(0xff020101),
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: Image.asset(AssetsPath.mudrasIcon)),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        // decoration: const BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage(
        //       AssetsPath.bg,
        //     ),
        //     fit: BoxFit.fill,
        //   ),
        // ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              children: [
                24.hGap,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CardButton(
                      onPressed: () {
                        context.push(Routes.memoryGameLandingPage).then(
                            (onValue) => _profileBloc.add(GetAllCoinsEvent()));
                      },
                      buttonName: appLocalization.memoryMatch,
                      buttonIcon: AssetsPath.memoryGameIcon,
                    ),
                    CardButton(
                      onPressed: () {
                        context.push(Routes.jumbleLandingScreen).then(
                            (onValue) => _profileBloc.add(GetAllCoinsEvent()));
                      },
                      buttonName: appLocalization.jumbleWords,
                      buttonIcon: AssetsPath.jumbleGameIcon,
                    ),
                    CardButton(
                      onPressed: () => context
                          .push(Routes.meditationLandingScreen)
                          .then((onValue) =>
                              _profileBloc.add(GetAllCoinsEvent())),
                      buttonName: appLocalization.mindfulArcade,
                      buttonIcon: AssetsPath.mindfulArcadeIcon,
                    ),
                    // CardButton(
                    //   onPressed: () {},
                    //   buttonName: 'Find the items',
                    //   buttonIcon: AssetsPath.findGameIcon,
                    // ),
                  ],
                ),
                24.hGap,
                CardGradientBorder(
                  onPressed: () {
                    context.push(Routes.quizLandingPage);
                  },
                  height: 70.h,
                  widgets: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset(
                        AssetsPath.quizGameIcon,
                      ),
                      15.wGap,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          TextWidget(
                            textContent: appLocalization.quiz,
                            tStyle: style.medium12!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                          TextWidget(
                            textContent:
                                appLocalization.testYourSpiritualKnowledge,
                            tStyle: style.medium12!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                24.hGap,
                CardGradientBorder(
                  padding:
                      EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
                  onPressed: () {},
                  height: 470.h,
                  widgets: Stack(
                    alignment: Alignment.center,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextWidget(
                            textContent: appLocalization.tryYourLuck,
                            tStyle: style.bold18!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                          Container(
                            height: 177.h,
                            width: 319.w,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(12),
                            ),
                          )
                        ],
                      ),
                      BlocProvider(
                        create: (context) => _bloc,
                        child: BlocConsumer<GameBloc, GameState>(
                          listener: (context, state) {
                            if (state is ShowLuckState &&
                                (state.data.played ?? false)) {
                              _startCountdown();
                            }
                          },
                          builder: (context, state) {
                            if (state is ShowLuckState) {
                              Random random = Random();
                              int randomIndex = random.nextInt(
                                  state.data.tryLocks.isEmpty
                                      ? 2
                                      : state.data.tryLocks.length);
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 250.h,
                                    child: FortuneWheel(
                                      animateFirst: false,
                                      indicators: [
                                        FortuneIndicator(
                                          alignment: Alignment.topCenter,
                                          child: Container(
                                            height: 25.h,
                                            width: 25.w,
                                            decoration: const BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage(
                                                  'assets/images/game_pointer.png',
                                                ),
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                      // selected: controller.stream,
                                      items: List.generate(
                                          state.data.tryLocks.length, (index) {
                                        return FortuneItem(
                                          onHorizontalDragStart:
                                              (dragStartDetails) {},
                                          onVerticalDragStart:
                                              (dragStartDetails) {},
                                          onHorizontalDragDown:
                                              (dragStartDetails) {},
                                          onHorizontalDragUpdate:
                                              (dragStartDetails) {},
                                          style: FortuneItemStyle(
                                              color: getColor()),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(state
                                                  .data.tryLocks[index].coins
                                                  .toString()),
                                              10.wGap,
                                              Image.asset(
                                                AssetsPath.coinIcon,
                                              )
                                            ],
                                          ),
                                        );
                                      }),
                                    ),
                                  ),
                                  20.hGap,
                                  if (state.data.played)
                                    Column(
                                      children: [
                                        Center(
                                          child: Text(
                                            appLocalization
                                                .comeBackForYourNextSpin,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        5.hGap,
                                        CommonElevatedButton(
                                          label: _countdownText,
                                          isDisable: true,
                                          width: 150.w,
                                        ),
                                      ],
                                    )
                                  else
                                    ValueListenableBuilder(
                                        valueListenable: earnedMudras,
                                        builder: (context, val, _) {
                                          return Align(
                                            alignment: Alignment.bottomCenter,
                                            child: CommonElevatedButton(
                                              onPressed: () async {
                                                controller.add(randomIndex);
                                                _bloc.add(PostLuckPoints(
                                                    id: state
                                                            .data
                                                            .tryLocks[
                                                                randomIndex]
                                                            .id ??
                                                        -1));
                                                Future.delayed(
                                                    const Duration(seconds: 5),
                                                    () {
                                                  earnedMudras.value = state
                                                      .data
                                                      .tryLocks[randomIndex]
                                                      .coins
                                                      .toString();
                                                });
                                                animateRotation(
                                                  rotations,
                                                  const Duration(seconds: 1),
                                                  55,
                                                  3,
                                                );
                                              },
                                              width: 163.w,
                                              label: appLocalization.spinNow,
                                              isDisable: val.isEmpty
                                                  ? state.data.played ?? false
                                                  : true,
                                            ),
                                          );
                                        }),
                                ],
                              );
                            } else {
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 250.h,
                                    child: FortuneWheel(
                                      onAnimationEnd: () {},
                                      animateFirst: false,
                                      indicators: [
                                        FortuneIndicator(
                                          alignment: Alignment.topCenter,
                                          child: Container(
                                            height: 25.h,
                                            width: 25.w,
                                            decoration: const BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage(
                                                  'assets/images/game_pointer.png',
                                                ),
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                      selected: controller.stream,
                                      items: List.generate(newData.length,
                                          (index) {
                                        return FortuneItem(
                                          onHorizontalDragStart:
                                              (dragStartDetails) {},
                                          onVerticalDragStart:
                                              (dragStartDetails) {},
                                          onHorizontalDragDown:
                                              (dragStartDetails) {},
                                          onHorizontalDragUpdate:
                                              (dragStartDetails) {},
                                          style: FortuneItemStyle(
                                              color: getColor()),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(newData[index].toString()),
                                              10.wGap,
                                              Image.asset(
                                                AssetsPath.coinIcon,
                                              )
                                            ],
                                          ),
                                        );
                                      }),
                                    ),
                                  ),
                                  10.hGap,
                                  Align(
                                    alignment: Alignment.bottomCenter,
                                    child: CommonElevatedButton(
                                      onPressed: () {
                                        // animateRotation(
                                        //     rotations, const Duration(seconds: 1), 55, 3);
                                      },
                                      width: 163.w,
                                      label: appLocalization.spinNow,
                                      isDisable: true,
                                    ),
                                  ),
                                ],
                              );
                            }
                          },
                        ),
                      ),
                      Positioned(
                        bottom: 130,
                        child: ValueListenableBuilder(
                            valueListenable: earnedMudras,
                            builder: (context, val, _) {
                              if (val.isEmpty) {
                                return const SizedBox.shrink();
                              }
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(
                                    15), // Rounded corners
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(
                                      sigmaX: 10, sigmaY: 10), // Blur effect
                                  child: Container(
                                    padding:
                                        EdgeInsets.symmetric(vertical: 5.h),
                                    width: 250.w,
                                    decoration: BoxDecoration(
                                      color: Colors.white
                                          .withOpacity(0.2), // Blurred color
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Column(
                                      children: [
                                        TextWidget(
                                          textContent: appLocalization.wohooo,
                                          tStyle: style.bold26!.copyWith(
                                            color: Colors.black,
                                          ),
                                        ),
                                        TextWidget(
                                          textContent:
                                              appLocalization.earnedMudras(val),
                                          tStyle: style.regular14!.copyWith(
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                      ),
                      // Stack(
                      //   alignment: Alignment.center,
                      //   children: [
                      //     Image.asset(
                      //       'assets/images/game_spinner1.png',
                      //     ),
                      //     ValueListenableBuilder(
                      //         valueListenable: rotations,
                      //         builder: (context, val, _) {
                      //           return Transform.rotate(
                      //             angle: (val) * (3.14159265359 / 180),
                      //             alignment: Alignment.center,
                      //             child: Container(
                      //               width: 15.w,
                      //               height: 215.h,
                      //               decoration: const BoxDecoration(
                      //                 image: DecorationImage(
                      //                     alignment: Alignment.topCenter,
                      //                     image: AssetImage(
                      //                         'assets/images/game_pointer.png')),
                      //                 // color: Colors.green,
                      //               ),
                      //             ),
                      //           );
                      //         }),
                      //     Align(
                      //       alignment: Alignment.bottomCenter,
                      //       child: CommonElevatedButton(
                      //         onPressed: () {
                      //           animateRotation(rotations,
                      //               const Duration(seconds: 1), 55, 3);
                      //         },
                      //         width: 163.w,
                      //         label: "Spin Now",
                      //       ),
                      //     )
                      //   ],
                      // ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
