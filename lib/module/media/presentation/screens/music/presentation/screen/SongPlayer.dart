import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/song_player_argumets.dart';
import 'package:daiv/utils/audio_common_service.dart';
import 'package:daiv/utils/common_widgets/custom_lottie_animation.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../../../../utils/common_widgets/custom_text_widget.dart';

class SongPlayer extends StatefulWidget {
  const SongPlayer({super.key, required this.songs});

  final SongPLayerArguments songs;

  @override
  State<SongPlayer> createState() => _SongPlayerState();
}

class _SongPlayerState extends State<SongPlayer>
    with SingleTickerProviderStateMixin {
  final AudioPlayerService _service = AudioPlayerService();
  final ValueNotifier<bool> isPlaying = ValueNotifier<bool>(false);
  late ValueNotifier<int> index;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _controller.repeat();

    // if (!_service.isPlaying) {
    index = ValueNotifier<int>(widget.songs.index);

    _service.playAudio(widget.songs.songs, 0).then((val) {
      isPlaying.value = true;
    });
    // }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String minutes = twoDigits(d.inMinutes.remainder(60));
    String seconds = twoDigits(d.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(AssetsPath.bg), fit: BoxFit.cover)),
        child: ValueListenableBuilder(
            valueListenable: index,
            builder: (context, val, _) {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                // decoration: BoxDecoration(
                //   color: Colors.black,
                //   image: DecorationImage(
                //     image: NetworkImage(
                //       widget.songs.songs[val].thumbnailUrl,
                //     ),
                //     fit: BoxFit.fill,
                //   ),
                // ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CustomSvgIcons(
                          height: 10.h,
                          padding: EdgeInsets.only(
                            right: 20.w,
                            top: 20.w,
                            bottom: 20.w,
                          ),
                          icon: SvgIcons.backArrowIcon,
                          onTap: () => context.pop(),
                        ),
                        // 10.wGap,
                        // TextWidget(
                        //   textContent: 'Now Playing',
                        //   tStyle: style.semiBold20!,
                        // ),
                        const Spacer(),
                        CustomSvgIcons(
                          padding: EdgeInsets.only(
                            left: 20.w,
                            top: 20.w,
                            bottom: 20.w,
                          ),
                          height: 20.h,
                          icon: SvgIcons.shareIcon,
                        ),
                      ],
                    ),
                    Container(
                      height: 400,
                      width: 400,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black,
                        image: DecorationImage(
                          image: NetworkImage(
                            widget.songs.songs[index.value].thumbnailUrl,
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const Spacer(),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomSvgIcons(
                          height: 20.h,
                          width: 20.w,
                          icon: SvgIcons.favIcon,
                          onTap: () {},
                        ),
                        const Spacer(),
                        CustomSvgIcons(
                          height: 40.h,
                          width: 40.w,
                          icon: SvgIcons.playIcon,
                          onTap: () {
                            if (index.value > 0) {
                              index.value = index.value - 1;

                              _service.prevSong().then((val) {
                                isPlaying.value = true;
                              });
                            }
                          },
                        ),
                        15.wGap,
                        ValueListenableBuilder(
                            valueListenable: isPlaying,
                            builder: (context, value, child) {
                              return Container(
                                width: 60.w,
                                height: 60.h,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        color:
                                            const Color(0xFF000000).withOpacity(0.14),
                                        blurRadius: 3,
                                        spreadRadius: 1,
                                        offset: const Offset(0, 5),
                                      ),
                                    ]),

                                child: Padding(
                                  padding: const EdgeInsets.all(18.0),
                                  child: CustomSvgIcons(
                                    height: 30.h,
                                    width: 30.w,
                                    icon: value
                                        ? SvgIcons.shanIocn
                                        : SvgIcons.playIcon,
                                    onTap: () {
                                      isPlaying.value = !isPlaying.value;
                                      if (!isPlaying.value) {
                                        _service.pauseAudio();
                                        _controller.stop();
                                      } else {
                                        _service.resumeAudio();
                                        _controller.repeat();
                                      }
                                    },
                                  ),
                                ),
                              );
                            }),
                        15.wGap,
                        SizedBox(
                          width: 40.w,
                          child: CustomSvgIcons(
                            height: 40.h,
                            width: 40.w,
                            icon: SvgIcons.notificationIcon,
                            onTap: () {
                              if (index.value < widget.songs.songs.length) {
                                index.value = index.value + 1;

                                _service.nextSong().then((val) {
                                  isPlaying.value = true;
                                });
                              }
                            },
                          ),
                        ),
                        const Spacer(),
                        CustomSvgIcons(
                          height: 20.h,
                          width: 20.w,
                          icon: SvgIcons.samajIocn,
                          onTap: () {},
                        ),
                      ],
                    ),
                    20.hGap,
                    // CustomLottieAnimation(
                    //   height: 50.h,
                    //   width: 330.w,
                    //   assets: LottieAnimation.aartiAnimation,
                    //   controller: _controller,
                    // ),
                    StreamBuilder(
                        stream: _service.positionStream,
                        builder: (context, snap) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextWidget(
                                textContent: formatDuration(Duration(
                                    seconds: snap.data?.inSeconds ?? 0)),
                                tStyle: theme
                                    .extension<TextStyleThemeExtension>()!
                                    .medium11!,
                              ),
                              TextWidget(
                                textContent: formatDuration(Duration(
                                    seconds:
                                        ((_service.totalDuration?.inSeconds ??
                                                0) -
                                            (snap.data?.inSeconds ?? 0)))),
                                tStyle: theme
                                    .extension<TextStyleThemeExtension>()!
                                    .medium11!,
                              ),
                            ],
                          );
                        }),
                    20.hGap,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomSvgIcons(
                          icon: SvgIcons.editIcon,
                          onTap: () {
                            // context.push(
                            //   Routes.musicSongPlayerAddToPlaylist,
                            //   extra: AddToPlaylistArgument(
                            //     songId:
                            //         widget.songs.songs[index.value].id.toString(),
                            //   ),
                            // );
                          },
                        ),
                        Column(
                          children: [
                            TextWidget(
                              textContent:
                                  widget.songs.songs[index.value].title,
                              tStyle: style.semiBold14!,
                            ),
                            TextWidget(
                              textContent:
                                  widget.songs.songs[index.value].artistName,
                              tStyle: style.regular14lightGrey!,
                            ),
                          ],
                        ),
                        CustomSvgIcons(icon: SvgIcons.favIcon),
                      ],
                    ),
                    20.hGap,
                    // GestureDetector(
                    //   onTap: () => context.push(Routes.musicSongPlayerSongLyrics),
                    //   child: TextWidget(
                    //     textContent: 'Preview lyrics',
                    //     tStyle: style.semiBold12!.copyWith(
                    //       decoration: TextDecoration.underline,
                    //     ),
                    //   ),
                    // ),
                    20.hGap,
                  ],
                ),
              );
            }),
      ),
    );
  }
}
