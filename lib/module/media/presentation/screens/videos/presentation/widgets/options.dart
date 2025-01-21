import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/videos/domain/video_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/video_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/bloc/video_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_xlider/flutter_xlider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';

class Options extends StatefulWidget {
  const Options({
    super.key,
    required this.videoArguments,
    required this.controller,
    required this.isPlaying,
    required this.resume,
    required this.skip,
    required this.onSlide,
    required this.isHorizontal,
    required this.heightFoHor,
  });

  final VideoArguments videoArguments;
  final VideoPlayerController controller;
  final ValueNotifier<bool> isPlaying;
  final ValueNotifier<bool> isHorizontal;
  final ValueNotifier<double> heightFoHor;
  final Function() resume;
  final Function(int duration, bool isBack) skip;
  final Function(int handlerIndex, dynamic lowerValue, dynamic upperValue)
      onSlide;

  @override
  State<Options> createState() => _OptionsState();
}

class _OptionsState extends State<Options> {
  final ValueNotifier<String> updateDateDuration = ValueNotifier<String>('');

  String formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String minutes = twoDigits(d.inMinutes.remainder(60));
    String seconds = twoDigits(d.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  bool _isSharing = false;

  bool isFav = false;
  late VideoBloc _bloc;
  bool isFavLoading = false;

  @override
  void initState() {
    isFav = widget.videoArguments.isFav;
    _bloc = VideoBloc(VideoRepoImpl());
    widget.controller.addListener(() {
      if (widget.controller.value.isInitialized) {
        updateDateDuration.value =
            formatDuration(widget.controller.value.position);
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    return BlocProvider.value(
      value: _bloc,
      child: BlocListener<VideoBloc, VideoState>(
        listener: (context, state) {
          // if (state is FavLoading) {
          //   isFavLoading = true;
          // }
          // if (state is VideoFav) {
          //   isFav = state.isFav;
          //   isFavLoading = false;
          // }
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              height: 150.h,
              child: BlocBuilder<VideoBloc, VideoState>(
                builder: (context, state) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      20.wGap,
                      CustomSvgIcons(
                        icon: SvgIcons.backIcon,
                        color: Colors.white,
                        onTap: () {
                          SystemChrome.setPreferredOrientations([
                            DeviceOrientation.portraitUp,
                            DeviceOrientation.portraitDown,
                          ]);
                          SystemChrome.setEnabledSystemUIMode(
                              SystemUiMode.manual,
                              overlays: SystemUiOverlay.values);
                          updateDateDuration.dispose();
                          widget.isHorizontal.value = false;
                          widget.heightFoHor.value = 117.w;
                        },
                      ),
                      5.wGap,
                      TextWidget(
                        textContent: appLocalizations.nowPlaying,
                        tStyle: theme
                            .extension<TextStyleThemeExtension>()!
                            .semiBold9!
                            .copyWith(
                              color: Colors.white,
                            ),
                      ),
                      2.wGap,
                      TextWidget(
                        textContent: widget.videoArguments.title,
                        tStyle: theme
                            .extension<TextStyleThemeExtension>()!
                            .semiBold6!
                            .copyWith(
                              color: Colors.white,
                            ),
                      ),
                      const Spacer(),
                      BlocBuilder<VideoBloc, VideoState>(
                        buildWhen: (pre, cur) {
                          return (cur is FavState);
                        },
                        builder: (context, state) {
                          if (state is FavState) {
                            return CustomSvgIcons(
                              color: !state.result ? Colors.white : null,
                              onTap: () => _bloc.add(DoFavEvent(
                                  id: widget.videoArguments.id.toString())),
                              icon: state.result
                                  ? SvgIcons.filledFav
                                  : SvgIcons.heartIcon,
                            );
                          } else {
                            return CustomSvgIcons(
                              onTap: () => _bloc.add(DoFavEvent(
                                  id: widget.videoArguments.id.toString())),
                              icon: widget.videoArguments.isFav
                                  ? SvgIcons.filledFav
                                  : SvgIcons.heartIcon,
                            );
                          }
                        },
                      ),
                      5.wGap,
                      CustomSvgIcons(
                        icon: SvgIcons.shareIcon,
                        color: Colors.white,
                        onTap: () async {
                          if (!_isSharing) {
                            setState(() {
                              _isSharing = true;
                            });
                            await Share.share(
                                appLocalizations.videoShareTemplates);
                            setState(() {
                              _isSharing = false;
                            });
                          }
                        },
                      ),
                      20.wGap,
                    ],
                  );
                },
              ),
            ),
            SizedBox(
              height: 100.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 20.w,
                    child: CustomSvgIcons(
                      height: 90.h,
                      icon: SvgIcons.backward10Second,
                      onTap: () => widget.skip(10, true),
                    ),
                  ),
                  15.wGap,
                  ValueListenableBuilder(
                      valueListenable: widget.isPlaying,
                      builder: (context, value, child) {
                        return SizedBox(
                          width: 40.w,
                          child: CustomSvgIcons(
                            height: 100.h,
                            icon: value
                                ? SvgIcons.pauseVideoIcon
                                : SvgIcons.playVideoIcon,
                            onTap: widget.resume,
                          ),
                        );
                      }),
                  15.wGap,
                  SizedBox(
                    width: 20.w,
                    child: CustomSvgIcons(
                      height: 90.h,
                      icon: SvgIcons.foreward10Second,
                      onTap: () => widget.skip(10, false),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 150.h,
              margin: EdgeInsets.only(left: 5.w, right: 5.w),
              child: ValueListenableBuilder<String>(
                valueListenable: updateDateDuration,
                builder: (context, value, child) {
                  Duration current = widget.controller.value.position;

                  return Column(
                    children: [
                      FlutterSlider(
                        handlerHeight: 45.h,
                        values: [current.inSeconds.toDouble()],
                        max: widget.controller.value.duration.inSeconds
                            .toDouble(),
                        min: 0,
                        trackBar: FlutterSliderTrackBar(
                          inactiveTrackBar: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          activeTrackBar: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          activeTrackBarHeight: 5.h,
                          inactiveTrackBarHeight: 5.h,
                        ),
                        handler: FlutterSliderHandler(
                          decoration: const BoxDecoration(
                            color: Colors.transparent,
                          ),
                          child: Container(
                            height: 25.h,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        onDragging: widget.onSlide,
                      ),
                      // 10.wGap,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: 20.w,
                            child: TextWidget(
                              textContent: formatDuration(current),
                              tStyle: theme
                                  .extension<TextStyleThemeExtension>()!
                                  .regular4!
                                  .copyWith(
                                    color: Colors.white,
                                  ),
                            ),
                          ),
                          SizedBox(
                            width: 20.w,
                            child: TextWidget(
                              textContent:
                                  '-${formatDuration((widget.controller.value.duration - current))}',
                              tStyle: theme
                                  .extension<TextStyleThemeExtension>()!
                                  .regular4!
                                  .copyWith(
                                    color: Colors.white,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
