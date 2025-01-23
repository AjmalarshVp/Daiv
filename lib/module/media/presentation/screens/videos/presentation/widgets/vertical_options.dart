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
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';

class VerticalOption extends StatefulWidget {
  const VerticalOption({
    super.key,
    required this.videoArguments,
    required this.controller,
    required this.isPlaying,
    required this.resume,
    required this.skip,
    required this.onSlide,
    required this.onWideTap,
  });

  final VideoArguments videoArguments;
  final VideoPlayerController controller;
  final ValueNotifier<bool> isPlaying;
  final Function() resume;
  final Function(int duration, bool isBack) skip;
  final Function(int handlerIndex, dynamic lowerValue, dynamic upperValue)
      onSlide;
  final VoidCallback onWideTap;

  @override
  State<VerticalOption> createState() => _VerticalOptionState();
}

class _VerticalOptionState extends State<VerticalOption> {
  final ValueNotifier<String> updateDateDuration = ValueNotifier<String>('');

  String formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String minutes = twoDigits(d.inMinutes.remainder(60));
    String seconds = twoDigits(d.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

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
        if (widget.controller.value.isCompleted) {
          widget.isPlaying.value = false;
        }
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
          children: [
            20.hGap,
            SizedBox(
              height: 30.h,
              child: BlocBuilder<VideoBloc, VideoState>(
                builder: (context, state) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      15.wGap,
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
                          context.pop();
                        },
                      ),
                      const Spacer(),
                      CustomSvgIcons(
                        icon: SvgIcons.wideIcon,
                        color: Colors.white,
                        onTap: widget.onWideTap,
                      ),
                      20.wGap,
                    ],
                  );
                },
              ),
            ),
            const Spacer(),
            SizedBox(
              height: 40.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomSvgIcons(
                    height: 24.h,
                    icon: SvgIcons.backward10Second,
                    onTap: () => widget.skip(10, true),
                  ),
                  40.wGap,
                  ValueListenableBuilder(
                      valueListenable: widget.isPlaying,
                      builder: (context, value, child) {
                        return CustomSvgIcons(
                          height: 30.h,
                          icon: value
                              ? SvgIcons.pauseVideoIcon
                              : SvgIcons.playVideoIcon,
                          onTap: widget.resume,
                        );
                      }),
                  40.wGap,
                  CustomSvgIcons(
                    height: 24.h,
                    icon: SvgIcons.foreward10Second,
                    onTap: () => widget.skip(10, false),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Container(
              height: 55.h,
              margin: EdgeInsets.only(left: 5.w, right: 5.w),
              child: ValueListenableBuilder<String>(
                builder: (context, value, child) {
                  Duration current = widget.controller.value.position;

                  return Column(
                    children: [
                      FlutterSlider(
                        handlerHeight: 15.h,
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
                          activeTrackBarHeight: 2.h,
                          inactiveTrackBarHeight: 2.h,
                        ),
                        handler: FlutterSliderHandler(
                          decoration: const BoxDecoration(
                            color: Colors.transparent,
                          ),
                          child: Container(
                            height: 10.h,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        onDragging: widget.onSlide,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: 50.w,
                            child: TextWidget(
                              textContent: formatDuration(current),
                              tStyle: theme
                                  .extension<TextStyleThemeExtension>()!
                                  .regular14!
                                  .copyWith(
                                    color: Colors.white,
                                  ),
                            ),
                          ),
                          SizedBox(
                            width: 50.w,
                            child: TextWidget(
                              textContent:
                                  '-${formatDuration((widget.controller.value.duration - current))}',
                              tStyle: theme
                                  .extension<TextStyleThemeExtension>()!
                                  .regular14!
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
                valueListenable: updateDateDuration,
              ),
            ),
            10.hGap,
          ],
        ),
      ),
    );
  }
}
