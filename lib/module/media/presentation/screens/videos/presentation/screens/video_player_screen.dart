import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/video_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/options.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/vertical_options.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerScreen extends StatefulWidget {
  const VideoPlayerScreen({super.key, required this.videoArguments});
  final VideoArguments videoArguments;

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  final ValueNotifier<bool> options = ValueNotifier<bool>(false);
  final ValueNotifier<bool> isHorizontal = ValueNotifier<bool>(false);
  final ValueNotifier<double> heightFoHor = ValueNotifier<double>(239.h);
  final ValueNotifier<bool> isPlaying = ValueNotifier<bool>(false);
  final ValueNotifier<bool> expansion = ValueNotifier<bool>(false);
  int max = 0;
  int min = 0;
  late VideoPlayerController _playerController;
  late Future<void> futureController;

  @override
  void initState() {
    // SystemChrome.setPreferredOrientations([
    //   DeviceOrientation.landscapeRight,
    //   DeviceOrientation.landscapeLeft,
    // ]);
    // SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    // WidgetsBinding.instance.addObserver(this);

    _playerController =
        VideoPlayerController.networkUrl(Uri.parse(widget.videoArguments.url));

    futureController = _playerController.initialize();
    _playerController.play().whenComplete(() {
      isPlaying.value = true;
    });
    super.initState();
  }

  @override
  void dispose() {
    options.dispose();
    // WidgetsBinding.instance.removeObserver(this);

    _playerController.dispose();
    isPlaying.dispose();
    // SystemChrome.setPreferredOrientations([
    //   DeviceOrientation.portraitUp,
    //   DeviceOrientation.portraitDown,
    // ]);
    // SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
    //     overlays: SystemUiOverlay.values);
    super.dispose();
  }

  // @override
  // void didChangeMetrics() {
  //   super.didChangeMetrics();
  //
  //   final orientation = MediaQuery.of(context).orientation;
  //
  //   if (orientation == Orientation.portrait) {
  //     SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
  //
  //     isHorizontal.value = true;
  //     heightFoHor.value = MediaQuery.sizeOf(context).width;
  //   } else if (orientation == Orientation.landscape) {
  //     SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
  //         overlays: SystemUiOverlay.values);
  //     isHorizontal.value = false;
  //     heightFoHor.value = 239.h;
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            ValueListenableBuilder(
                valueListenable: heightFoHor,
                builder: (context, height, _) {
                  return AnimatedContainer(
                    height: height,
                    width: MediaQuery.sizeOf(context).width,
                    duration: const Duration(milliseconds: 300),
                    child: FutureBuilder(
                      future: futureController,
                      builder: (BuildContext context, AsyncSnapshot snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                              child: CircularProgressIndicator());
                        } else {
                          return GestureDetector(
                            onTap: () {
                              options.value = !options.value;
                            },
                            child: Stack(
                              children: [
                                SizedBox(
                                  height: MediaQuery.of(context).size.height,
                                  width: MediaQuery.of(context).size.width,
                                  child: AspectRatio(
                                    aspectRatio:
                                        _playerController.value.aspectRatio,
                                    child: VideoPlayer(
                                      _playerController,
                                    ),
                                  ),
                                ),
                                ValueListenableBuilder(
                                  valueListenable: isHorizontal,
                                  builder: (context, val, _) {
                                    if (val) {
                                      return ValueListenableBuilder(
                                          valueListenable: options,
                                          builder: (context, value, child) {
                                            if (value) {
                                              return Options(
                                                videoArguments:
                                                    widget.videoArguments,
                                                isPlaying: isPlaying,
                                                onSlide: (int handlerIndex,
                                                    lowerValue, upperValue) {
                                                  _playerController.pause();
                                                  isPlaying.value = false;
                                                  _playerController.seekTo(
                                                    Duration(
                                                      seconds:
                                                          lowerValue.toInt(),
                                                    ),
                                                  );
                                                  _playerController.play();
                                                  isPlaying.value = true;
                                                },
                                                controller: _playerController,
                                                resume: () {
                                                  if (isPlaying.value) {
                                                    _playerController.pause();
                                                    isPlaying.value = false;
                                                  } else {
                                                    _playerController.play();
                                                    isPlaying.value = true;
                                                  }
                                                },
                                                skip: (int duration,
                                                    bool isBack) {
                                                  _playerController.pause();
                                                  isPlaying.value = false;
                                                  if (isBack) {
                                                    _playerController.seekTo(
                                                      (_playerController
                                                              .value.position -
                                                          Duration(
                                                            seconds: duration
                                                                .toInt(),
                                                          )),
                                                    );
                                                  } else {
                                                    _playerController.seekTo(
                                                      (_playerController
                                                              .value.position +
                                                          Duration(
                                                            seconds: duration
                                                                .toInt(),
                                                          )),
                                                    );
                                                  }
                                                  _playerController.play();
                                                  isPlaying.value = true;
                                                },
                                                isHorizontal: isHorizontal,
                                                heightFoHor: heightFoHor,
                                              );
                                            } else {
                                              return const SizedBox.shrink();
                                            }
                                          });
                                    } else {
                                      return SizedBox(
                                        height: 239.h,
                                        width: MediaQuery.sizeOf(context).width,
                                        child: ValueListenableBuilder(
                                            valueListenable: options,
                                            builder: (context, value, child) {
                                              if (value) {
                                                return VerticalOption(
                                                  videoArguments:
                                                      widget.videoArguments,
                                                  isPlaying: isPlaying,
                                                  onSlide: (int handlerIndex,
                                                      lowerValue, upperValue) {
                                                    _playerController.pause();
                                                    isPlaying.value = false;
                                                    _playerController.seekTo(
                                                      Duration(
                                                        seconds:
                                                            lowerValue.toInt(),
                                                      ),
                                                    );
                                                    _playerController.play();
                                                    isPlaying.value = true;
                                                  },
                                                  controller: _playerController,
                                                  resume: () {
                                                    if (isPlaying.value) {
                                                      _playerController.pause();
                                                      isPlaying.value = false;
                                                    } else {
                                                      _playerController.play();
                                                      isPlaying.value = true;
                                                    }
                                                  },
                                                  skip: (int duration,
                                                      bool isBack) {
                                                    _playerController.pause();
                                                    isPlaying.value = false;
                                                    if (isBack) {
                                                      _playerController.seekTo(
                                                        (_playerController.value
                                                                .position -
                                                            Duration(
                                                              seconds: duration
                                                                  .toInt(),
                                                            )),
                                                      );
                                                    } else {
                                                      _playerController.seekTo(
                                                        (_playerController.value
                                                                .position +
                                                            Duration(
                                                              seconds: duration
                                                                  .toInt(),
                                                            )),
                                                      );
                                                    }
                                                    _playerController.play();
                                                    isPlaying.value = true;
                                                  },
                                                  onWideTap: () {
                                                    SystemChrome
                                                        .setPreferredOrientations([
                                                      DeviceOrientation
                                                          .landscapeRight,
                                                      DeviceOrientation
                                                          .landscapeLeft,
                                                    ]);
                                                    SystemChrome
                                                        .setEnabledSystemUIMode(
                                                            SystemUiMode
                                                                .immersive);
                                                    isHorizontal.value = true;
                                                    heightFoHor.value =
                                                        MediaQuery.sizeOf(
                                                                context)
                                                            .width;
                                                  },
                                                );
                                              } else {
                                                return const SizedBox.shrink();
                                              }
                                            }),
                                      );
                                    }
                                  },
                                )
                              ],
                            ),
                          );
                        }
                      },
                    ),
                  );
                }),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: ValueListenableBuilder(
                valueListenable: isHorizontal,
                builder: (context, horizon, _) {
                  if (!horizon) {
                    return Container(
                      height: 530.h,
                      padding: EdgeInsets.symmetric(vertical: 15.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              TextWidget(
                                maxLines: 1,
                                overFlow: TextOverflow.ellipsis,
                                textContent:
                                    'Power of Mantras in Everyday Life',
                                tStyle: style.medium16!.copyWith(
                                  color: Colors.black,
                                ),
                              ),
                              const Spacer(),
                              CustomSvgIcons(
                                color: const Color(0xff67687C),
                                icon: SvgIcons.heartIcon,
                              ),
                              10.wGap,
                              CustomSvgIcons(
                                color: const Color(0xff67687C),
                                icon: SvgIcons.shareIcon,
                              ),
                            ],
                          ),
                          12.hGap,
                          ValueListenableBuilder(
                            valueListenable: expansion,
                            builder: (context, expaned, _) {
                              return Row(
                                children: [
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    height: expaned ? 204.h : 17.h,
                                    width: expaned ? 317.w : 279.w,
                                    child: TextWidget(
                                      maxLines: expaned ? 12 : 1,
                                      tAlign: TextAlign.left,
                                      textContent:
                                          'The Bhagavad Gita, a 700-verse scripture from the epic Mahabharata, is a profound dialogue between Prince Arjuna and Lord Krishna on the battlefield of Kurukshetra. The story begins with Arjuna in moral turmoil, reluctant to fight in a war against his own relatives, teachers, and friends. Torn between his duty as a warrior and his love for his family, Arjuna is paralyzed by doubt and sorrow. Seeking guidance, he turns to Krishna, his charioteer, who begins to impart spiritual wisdom. Krishna explains that the soul is eternal and unaffected by physical death, urging Arjuna to rise above his emotions and fulfill his dharma (duty).',
                                      tStyle: style.regular12!.copyWith(
                                        color: const Color(0xff2C2C39),
                                      ),
                                    ),
                                  ),
                                  if (!expaned)
                                    GestureDetector(
                                      onTap: () {
                                        expansion.value = true;
                                      },
                                      child: TextWidget(
                                        textContent: 'See More',
                                        tStyle: style.medium14!.copyWith(
                                          color: const Color(0xff8C5E26),
                                          decoration: TextDecoration.underline,
                                          decorationColor:
                                              const Color(0xff8C5E26),
                                        ),
                                      ),
                                    ),
                                ],
                              );
                            },
                          ),
                          10.hGap,
                          ValueListenableBuilder(
                              valueListenable: expansion,
                              builder: (context, val, _) {
                                return SizedBox(
                                  height: val ? 250.h : 435.h,
                                  child: ListView.separated(
                                    separatorBuilder: (context, i) {
                                      return 12.hGap;
                                    },
                                    itemCount: 10,
                                    itemBuilder: (_, index) {
                                      return Container(
                                        padding: EdgeInsets.only(right: 10.w),
                                        height: 233.h,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              height: 185.h,
                                              decoration: BoxDecoration(
                                                color: Colors.grey,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                image: const DecorationImage(
                                                  image: AssetImage(
                                                    AssetsPath.yMari,
                                                  ),
                                                  fit: BoxFit.fill,
                                                ),
                                              ),
                                              padding: EdgeInsets.only(
                                                top: 147.h,
                                                left: 277.w,
                                                right: 12.w,
                                                bottom: 12.h,
                                              ),
                                              child: Container(
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: Colors.black,
                                                  borderRadius:
                                                      BorderRadius.circular(4),
                                                ),
                                                child: TextWidget(
                                                  textContent: '05:30',
                                                  tStyle:
                                                      style.medium14!.copyWith(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    SizedBox(
                                                      height: 18.h,
                                                      width: 307.w,
                                                      child: TextWidget(
                                                        textContent:
                                                            'Astrology & Your Life: Conversations with Gurus',
                                                        tAlign: TextAlign.left,
                                                        overFlow: TextOverflow
                                                            .ellipsis,
                                                        maxLines: 1,
                                                        tStyle: style
                                                            .semiBold12!
                                                            .copyWith(
                                                          color: Colors.black,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 14.h,
                                                      child: TextWidget(
                                                        textContent:
                                                            '6.5k views',
                                                        tAlign: TextAlign.left,
                                                        overFlow: TextOverflow
                                                            .ellipsis,
                                                        maxLines: 1,
                                                        tStyle: style.regular11!
                                                            .copyWith(
                                                          color: const Color(
                                                              0xff67687C),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const Spacer(),
                                                CustomSvgIcons(
                                                  icon: SvgIcons.menuThreeDot,
                                                ),
                                                5.wGap,
                                              ],
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                );
                              }),
                        ],
                      ),
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
