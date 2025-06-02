import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/media/presentation/screens/videos/domain/video_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/video_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/bloc/video_bloc.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/options.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/trending_video_widget.dart';

// import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/trending_video_widget.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/vertical_options.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerScreen extends StatefulWidget {
  VideoPlayerScreen({super.key, required this.videoArguments});

  VideoArguments videoArguments;

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late VideoBloc _bloc;
  bool _isSharing = false;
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
    _bloc = VideoBloc(VideoRepoImpl())
      ..add(SetRecentVideo(id: widget.videoArguments.id));
    _bloc.add(GetAllTrendingVideo());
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
    final appLocalizations = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (res, dynamic) {
        if (isHorizontal.value) {
          SystemChrome.setPreferredOrientations([
            DeviceOrientation.portraitUp,
            DeviceOrientation.portraitDown,
          ]);
          SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
              overlays: SystemUiOverlay.values);
          isHorizontal.value = false;
          heightFoHor.value = 90.w;
        } else {
          context.pop();
        }
      },
      child: CustomScaffold(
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
                      color: Colors.black,
                      child: FutureBuilder(
                        future: futureController,
                        builder:
                            (BuildContext context, AsyncSnapshot snapshot) {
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
                                  Center(
                                    // height: MediaQuery.of(context).size.height,
                                    // width: MediaQuery.of(context).size.width,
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
                                          width:
                                              MediaQuery.sizeOf(context).width,
                                          child: ValueListenableBuilder(
                                              valueListenable: options,
                                              builder: (context, value, child) {
                                                if (value) {
                                                  return VerticalOption(
                                                    videoArguments:
                                                        widget.videoArguments,
                                                    isPlaying: isPlaying,
                                                    onSlide: (int handlerIndex,
                                                        lowerValue,
                                                        upperValue) {
                                                      _playerController.pause();
                                                      isPlaying.value = false;
                                                      _playerController.seekTo(
                                                        Duration(
                                                          seconds: lowerValue
                                                              .toInt(),
                                                        ),
                                                      );
                                                      _playerController.play();
                                                      isPlaying.value = true;
                                                    },
                                                    controller:
                                                        _playerController,
                                                    resume: () {
                                                      if (isPlaying.value) {
                                                        _playerController
                                                            .pause();
                                                        isPlaying.value = false;
                                                      } else {
                                                        _playerController
                                                            .play();
                                                        isPlaying.value = true;
                                                      }
                                                    },
                                                    skip: (int duration,
                                                        bool isBack) {
                                                      _playerController.pause();
                                                      isPlaying.value = false;
                                                      if (isBack) {
                                                        _playerController
                                                            .seekTo(
                                                          (_playerController
                                                                  .value
                                                                  .position -
                                                              Duration(
                                                                seconds: duration
                                                                    .toInt(),
                                                              )),
                                                        );
                                                      } else {
                                                        _playerController
                                                            .seekTo(
                                                          (_playerController
                                                                  .value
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
                                                  return const SizedBox
                                                      .shrink();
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
              BlocProvider(
                create: (context) => _bloc,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: ValueListenableBuilder(
                    valueListenable: isHorizontal,
                    builder: (context, horizon, _) {
                      if (!horizon) {
                        return Container(
                          height: 500.h,
                          padding: EdgeInsets.symmetric(vertical: 15.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  TextWidget(
                                    maxLines: 1,
                                    overFlow: TextOverflow.ellipsis,
                                    textContent: widget.videoArguments.title,
                                    tStyle: style.medium16!.copyWith(
                                      color: Colors.black,
                                    ),
                                  ),
                                  const Spacer(),
                                  BlocConsumer<VideoBloc, VideoState>(
                                    listener: (context, state) {
                                      if (state is FavState) {
                                        if (state.result) {
                                          CustomSnackBar(
                                            context: context,
                                            message: appLocalizations
                                                .addedToFavorites,
                                          ).showSuccess();
                                        } else {
                                          CustomSnackBar(
                                            context: context,
                                            message: appLocalizations
                                                .removedFromFavorites,
                                          ).showSuccess();
                                        }
                                      }
                                    },
                                    buildWhen: (pre, cur) {
                                      return (cur is FavState);
                                    },
                                    builder: (context, state) {
                                      if (state is FavState) {
                                        return CustomSvgIcons(
                                          onTap: () => !AuthService.isLoggedIn
                                              ? showLoginPromptDialog(context)
                                              : _bloc.add(DoFavEvent(
                                                  id: widget.videoArguments.id
                                                      .toString())),
                                          icon: widget.videoArguments.id ==
                                                      state.id &&
                                                  state.result
                                              ? SvgIcons.filledFav
                                              : SvgIcons.heart,
                                        );
                                      } else {
                                        return CustomSvgIcons(
                                          onTap: () => !AuthService.isLoggedIn
                                              ? showLoginPromptDialog(context)
                                              : _bloc.add(DoFavEvent(
                                                  id: widget.videoArguments.id
                                                      .toString())),
                                          icon: widget.videoArguments.isFav
                                              ? SvgIcons.filledFav
                                              : SvgIcons.heart,
                                        );
                                      }
                                    },
                                  ),
                                  10.wGap,
                                  CustomSvgIcons(
                                    onTap: () async {
                                      if (!_isSharing) {
                                        setState(() {
                                          _isSharing = true;
                                        });
                                        await Share.share(appLocalizations
                                            .videoShareTemplates);
                                        setState(() {
                                          _isSharing = false;
                                        });
                                      }
                                    },
                                    color: const Color(0xff67687C),
                                    icon: SvgIcons.shareIcon,
                                  ),
                                ],
                              ),
                              12.hGap,
                              ValueListenableBuilder(
                                valueListenable: expansion,
                                builder: (context, value, _) {
                                  return Column(
                                    children: [
                                      AnimatedContainer(
                                        duration:
                                            const Duration(milliseconds: 300),
                                        // width: value ? 317.w : 279.w,
                                        curve: Curves.easeInOut,
                                        child: TextWidget(
                                          maxLines: value ? null : 1,
                                          tAlign: TextAlign.left,
                                          overFlow: TextOverflow.fade,
                                          textContent:
                                              widget.videoArguments.desc,
                                          tStyle: style.regular12!.copyWith(
                                            color: const Color(0xff2C2C39),
                                          ),
                                        ),
                                      ),
                                      if (!value)
                                        Align(
                                          alignment: Alignment.centerRight,
                                          child: GestureDetector(
                                            onTap: () {
                                              expansion.value = true;
                                            },
                                            child: TextWidget(
                                              textContent:
                                                  appLocalizations.seeMore,
                                              tStyle: style.medium14!.copyWith(
                                                color: const Color(0xff8C5E26),
                                                decoration:
                                                    TextDecoration.underline,
                                                decorationColor:
                                                    const Color(0xff8C5E26),
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  );
                                },
                              ),
                              10.hGap,
                              BlocBuilder<VideoBloc, VideoState>(
                                buildWhen: (pre, cur) {
                                  return (cur is TrendingVideosState);
                                },
                                builder: (context, state) {
                                  if (state is TrendingVideosState) {
                                    if (state.model.isEmpty) {
                                      return const SizedBox.shrink();
                                    }
                                    return TrendingVideoWidget(
                                      isFromLanding: false,
                                      padding: EdgeInsets.zero,
                                      showMore: false,
                                      categoryName:
                                          appLocalizations.trendingVideos,
                                      data: state.model,
                                      onPlay: (VideoArguments argument) async {
                                        widget.videoArguments = argument;
                                        if (isPlaying.value) {
                                          await _playerController.pause();
                                          isPlaying.value = false;
                                        }
                                        _playerController =
                                            VideoPlayerController.networkUrl(
                                                Uri.parse(
                                                    widget.videoArguments.url));

                                        futureController =
                                            _playerController.initialize();
                                        _playerController
                                            .play()
                                            .whenComplete(() {
                                          isPlaying.value = true;
                                        });
                                        setState(() {});
                                      },
                                      onPressedThreeDot: (index) {
                                        _showCustomBottomSheet(context, context,
                                            index.favourite, index.id,
                                            isTrending: true);
                                      },
                                      onPop: () {},
                                    );
                                  } else {
                                    return const SizedBox.shrink();
                                  }
                                },
                              ),
                              // Expanded(
                              //   child: ListView.separated(
                              //     separatorBuilder: (context, i) {
                              //       return 12.hGap;
                              //     },
                              //     itemCount: 10,
                              //     itemBuilder: (_, index) {
                              //       return Container(
                              //         padding: EdgeInsets.only(right: 10.w),
                              //         height: 233.h,
                              //         child: Column(
                              //           crossAxisAlignment:
                              //               CrossAxisAlignment.start,
                              //           mainAxisAlignment:
                              //               MainAxisAlignment.spaceBetween,
                              //           children: [
                              //             Container(
                              //               height: 185.h,
                              //               decoration: BoxDecoration(
                              //                 color: Colors.grey,
                              //                 borderRadius:
                              //                     BorderRadius.circular(12),
                              //                 image: const DecorationImage(
                              //                   image: AssetImage(
                              //                     AssetsPath.yMari,
                              //                   ),
                              //                   fit: BoxFit.fill,
                              //                 ),
                              //               ),
                              //               padding: EdgeInsets.only(
                              //                 top: 147.h,
                              //                 left: 277.w,
                              //                 right: 12.w,
                              //                 bottom: 12.h,
                              //               ),
                              //               child: Container(
                              //                 alignment: Alignment.center,
                              //                 decoration: BoxDecoration(
                              //                   color: Colors.black,
                              //                   borderRadius:
                              //                       BorderRadius.circular(4),
                              //                 ),
                              //                 child: TextWidget(
                              //                   textContent: '05:30',
                              //                   tStyle: style.medium14!.copyWith(
                              //                     color: Colors.white,
                              //                   ),
                              //                 ),
                              //               ),
                              //             ),
                              //             Row(
                              //               children: [
                              //                 Column(
                              //                   crossAxisAlignment:
                              //                       CrossAxisAlignment.start,
                              //                   children: [
                              //                     SizedBox(
                              //                       height: 18.h,
                              //                       width: 307.w,
                              //                       child: TextWidget(
                              //                         textContent:
                              //                             'Astrology & Your Life: Conversations with Gurus',
                              //                         tAlign: TextAlign.left,
                              //                         overFlow:
                              //                             TextOverflow.ellipsis,
                              //                         maxLines: 1,
                              //                         tStyle: style.semiBold12!
                              //                             .copyWith(
                              //                           color: Colors.black,
                              //                         ),
                              //                       ),
                              //                     ),
                              //                     SizedBox(
                              //                       height: 14.h,
                              //                       child: TextWidget(
                              //                         textContent: '6.5k views',
                              //                         tAlign: TextAlign.left,
                              //                         overFlow:
                              //                             TextOverflow.ellipsis,
                              //                         maxLines: 1,
                              //                         tStyle:
                              //                             style.regular11!.copyWith(
                              //                           color:
                              //                               const Color(0xff67687C),
                              //                         ),
                              //                       ),
                              //                     ),
                              //                   ],
                              //                 ),
                              //                 const Spacer(),
                              //                 CustomSvgIcons(
                              //                   icon: SvgIcons.menuThreeDot,
                              //                 ),
                              //                 5.wGap,
                              //               ],
                              //             ),
                              //           ],
                              //         ),
                              //       );
                              //     },
                              //   ),
                              // ),
                            ],
                          ),
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCustomBottomSheet(
    BuildContext ctx,
    BuildContext blocCtx,
    bool isFav,
    int id, {
    bool isTrending = false,
    bool isRecentlyPlayed = false,
    bool isAll = false,
    int categoryId = -1,
  }) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      backgroundColor: theme.cardColor,
      elevation: 0,
      context: ctx,
      isScrollControlled: true,
      builder: (BuildContext context) {
        final appLocalizations = AppLocalizations.of(context)!;

        return BlocProvider.value(
          value: _bloc,
          child: BlocListener<VideoBloc, VideoState>(
            listener: (context, state) {
              if (state is FavState) {
                if (isAll) {
                  BlocProvider.of<VideoBloc>(blocCtx)
                      .add(GetCategoryVideo(id: categoryId.toString()));
                  _bloc.add(GetAllCategory());
                }
                if (isRecentlyPlayed) {
                  _bloc.add(GetAllRecentVideo());
                }
                if (isTrending) {
                  _bloc.add(GetAllTrendingVideo());
                }
              } else {
                context.pop();
              }
            },
            child: CustomBottomSheetContent(
              outerPadding: EdgeInsets.zero,
              height: 120.h,
              widget: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: AuthService.isLoggedIn
                          ? () => showLoginPromptDialog(context)
                          : () {
                              _bloc.add(DoFavEvent(id: id.toString()));
                            },
                      child: Row(
                        children: [
                          CustomSvgIcons(
                            icon: isFav
                                ? SvgIcons.favFilledIcon
                                : SvgIcons.favIcon,
                          ),
                          10.wGap,
                          TextWidget(
                            textContent: isFav
                                ? appLocalizations.removeFromFav
                                : appLocalizations.addToFav,
                            tStyle: theme
                                .extension<TextStyleThemeExtension>()!
                                .bold16!
                                .copyWith(
                                  color: const Color(0xff2C2C39),
                                ),
                          )
                        ],
                      ),
                    ),
                    15.hGap,
                    GestureDetector(
                      onTap: () async {
                        Share.share(appLocalizations.videoShareTemplates);
                      },
                      child: Row(
                        children: [
                          CustomSvgIcons(
                            icon: SvgIcons.shareIcon,
                            color: theme
                                .extension<CustomColors>()!
                                .grayColors
                                .secondColor,
                          ),
                          10.wGap,
                          TextWidget(
                            textContent: appLocalizations.share,
                            tStyle: theme
                                .extension<TextStyleThemeExtension>()!
                                .bold16!
                                .copyWith(
                                  color: const Color(0xff2C2C39),
                                ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
