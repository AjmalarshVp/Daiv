import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/song_player_argumets.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/player_widget.dart';
import 'package:daiv/utils/audio_common_service.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../widgets/fav_hamburger_widget.dart';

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
  final ValueNotifier<bool> isRepeatPlaying = ValueNotifier<bool>(false);
  final ValueNotifier<bool> isShufflePlaying = ValueNotifier<bool>(false);
  late ValueNotifier<int> index;
  late AnimationController _controller;

  List<String> songUrls = [];

  @override
  void initState() {
    super.initState();

    // _controller = AnimationController(
    //   duration: const Duration(seconds: 3),
    //   vsync: this,
    // );
    //
    // _controller.repeat();
    //
    // // Initialize index with default value
    // index = ValueNotifier<int>(
    //     widget.songs.index ?? 0); // Ensure default value if index is null
    //
    // // Wait for asynchronous tasks like playing the song
    // for (var song in widget.songs.songs) {
    //   songUrls.add(song.songAudio?.filePath ?? "");
    // }
    //
    // _service
    //     .playAudio(AudioArguments(
    //         songsUrl: songUrls,
    //         index: widget.songs.index,
    //         onEnd: (int num) {
    //           index.value = num;
    //         }))
    //     .then((val) {
    //   // Update the state that the song is playing
    //   isPlaying.value = true;
    // }).catchError((error) {});
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _controller.repeat();

    // 1. Initialise the local index ValueNotifier to listen to the service's index controller
    index = _service.intStreamController;

    // Wait for asynchronous tasks like playing the song
    for (var song in widget.songs.songs) {
      songUrls.add(song.songAudio?.filePath ?? "");
    }

    _service
        .playAudio(
      // 2. Removed the onEnd callback from AudioArguments
        AudioArguments(songsUrl: songUrls, index: widget.songs.index))
        .then((val) {
      // Update the state that the song is playing
      isPlaying.value = true;
    }).catchError((error) {});
  }

  @override
  void dispose() {
     _controller.dispose();
    _service.stopAudio();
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
    final size = MediaQuery.of(context).size;
    final appLocalizations = AppLocalizations.of(context)!;

    return CustomScaffold(
      appBar: CustomAppBar(
        title: appLocalizations.nowPlaying,
        favIcon: false,
        notificationIcon: true,
        searchIcon: true,
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        // decoration: const BoxDecoration(
        //     image: DecorationImage(
        //         image: AssetImage(AssetsPath.bg), fit: BoxFit.cover)),
        child: ValueListenableBuilder(
            valueListenable: index,
            builder: (context, val, _) {
              return Padding(
                padding: const EdgeInsets.only(top: 100),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: size.height * 0.5,
                      width: size.width * 0.9,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black,
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0xffF2CF66),
                            blurRadius: 10,
                            spreadRadius: 5,
                            offset: Offset(0,
                                10), // Move the shadow down (positive y-offset)
                          ),
                        ],
                        image: DecorationImage(
                          image: NetworkImage(
                            widget.songs.songs[index.value].songImage
                                    ?.filePath ??
                                "",
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          top: 0, bottom: 30, left: 0, right: 0),
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                                topRight: Radius.circular(12),
                                topLeft: Radius.circular(12)),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color:
                                    const Color(0xFF000000).withOpacity(0.14),
                                blurRadius: 3,
                                spreadRadius: 1,
                                offset: const Offset(10, 0),
                              ),
                            ]),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      TextWidget(
                                        textContent: widget.songs
                                                .songs[index.value].songName ??
                                            "",
                                        tStyle: style.medium20!,
                                      ),
                                      TextWidget(
                                        textContent: widget
                                                .songs
                                                .songs[index.value]
                                                .singerName ??
                                            "",
                                        tStyle: style.regular14lightGrey!
                                            .copyWith(fontSize: 16),
                                      ),
                                    ],
                                  ),
                                  CustomSvgIcons(
                                    height: 15.h,
                                    expandTouchable: true,
                                    touchableHeight: 40.h,
                                    touchableWidth: 30.w,
                                    icon: SvgIcons.menuThreeDot,
                                    onTap: !AuthService.isLoggedIn
                                        ? () => showLoginPromptDialog(context)
                                        : () async {
                                            bool? value =
                                                await FavouritesHamburger()
                                                    .show(
                                                        context,
                                                        widget
                                                            .songs
                                                            .songs[index.value]
                                                            .id,
                                                        widget
                                                                .songs
                                                                .songs[
                                                                    index.value]
                                                                .favourite ??
                                                            false,
                                                        widget
                                                            .songs
                                                            .songs[index.value]
                                                            .songName);
                                            if (value != null) {
                                              widget.songs.songs[index.value]
                                                  .favourite = value;
                                            }
                                          },
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  ValueListenableBuilder(
                                      valueListenable: isShufflePlaying,
                                      builder: (context, val, _) {
                                        return CustomSvgIcons(
                                          height: 20.h,
                                          width: 20.w,
                                          icon: SvgIcons.shuffleIcon,
                                          color: val ? Colors.red : null,
                                          onTap: () {
                                            // isShufflePlaying.value =
                                            //     !isShufflePlaying.value;
                                            // _service.shuffleAudio();
                                            isShufflePlaying.value = !isShufflePlaying.value;
                                            // Updated to pass the boolean state
                                            _service.shuffleAudio(isShufflePlaying.value);
                                          },
                                        );
                                      }),
                                  CustomSvgIcons(
                                    height: 20.h,
                                    width: 20.w,
                                    icon: SvgIcons.backWardIcon,
                                    onTap: () {
                                      // Call the service's prevSong which uses the native seekToPrevious
                                      _service.prevSong().then((val) {
                                        // No need to manually update index or check bounds here
                                        isPlaying.value = true;
                                      });
                                      // if (index.value > 0) {
                                      //   index.value = index.value - 1;
                                      //
                                      //   _service.prevSong().then((val) {
                                      //     isPlaying.value = true;
                                      //   });
                                      // } else {
                                      //   _service
                                      //       .playAudio(
                                      //         AudioArguments(
                                      //           songsUrl: songUrls,
                                      //           index: index.value,
                                      //           onEnd: (int num) {
                                      //             index.value = num;
                                      //           },
                                      //         ),
                                      //       )
                                      //       .then(
                                      //         (v) => isPlaying.value = true,
                                      //       );
                                      // }
                                    },
                                  ),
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
                                                  color: const Color(0xFF000000)
                                                      .withOpacity(0.14),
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
                                                  ? SvgIcons.pauseIcon
                                                  : SvgIcons.playIcon,
                                              onTap: () {
                                                isPlaying.value =
                                                    !isPlaying.value;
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
                                  SizedBox(
                                    width: 40.w,
                                    child: CustomSvgIcons(
                                      height: 20.h,
                                      width: 20.w,
                                      icon: SvgIcons.forwardIcon,
                                      onTap:(){
                                        _service.nextSong().then((val) {
                                          // No need to manually update index or check bounds here
                                          isPlaying.value = true;
                                        });
                                      }
                                      // index.value + 1 ==
                                      //         widget.songs.songs.length
                                      //     ? () {
                                      //         _service
                                      //             .playAudio(
                                      //               AudioArguments(
                                      //                 songsUrl: songUrls,
                                      //                 index: index.value,
                                      //                 onEnd: (int num) {
                                      //                   index.value = num;
                                      //                 },
                                      //               ),
                                      //             )
                                      //             .then((v) =>
                                      //                 isPlaying.value = true);
                                      //       }
                                      //     : () {
                                      //         if (index.value <
                                      //             widget.songs.songs.length) {
                                      //           index.value = index.value + 1;
                                      //
                                      //           _service.nextSong().then((val) {
                                      //             isPlaying.value = true;
                                      //           });
                                      //         }
                                      //       },
                                    ),
                                  ),
                                  ValueListenableBuilder(
                                      valueListenable: isRepeatPlaying,
                                      builder: (context, val, _) {
                                        return CustomSvgIcons(
                                          height: 20.h,
                                          width: 20.w,
                                          icon: SvgIcons.repeatIcon,
                                          color: val ? Colors.red : null,
                                          onTap: () {
                                            // isRepeatPlaying.value =
                                            //     !isRepeatPlaying.value;
                                            // _service.repeatAudio(
                                            //     isRepeatPlaying.value);
                                            isRepeatPlaying.value = !isRepeatPlaying.value;
                                            // Updated to pass the boolean state
                                            _service.repeatAudio(isRepeatPlaying.value);
                                          },
                                        );
                                      }),
                                ],
                              ),
                              20.hGap,
                              StreamBuilder<PositionData>(
                                stream: _service.positionDataStream,
                                builder: (context, snapshot) {
                                  final positionData = snapshot.data;
                                  return SeekBar(
                                    duration:
                                        positionData?.duration ?? Duration.zero,
                                    position:
                                        positionData?.position ?? Duration.zero,
                                    bufferedPosition:
                                        positionData?.bufferedPosition ??
                                            Duration.zero,
                                    onChangeEnd: _service.seekTo,
                                  );
                                },
                              ),
                              StreamBuilder(
                                  stream: _service.positionStream,
                                  builder: (context, snap) {
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        TextWidget(
                                          textContent: formatDuration(Duration(
                                              seconds:
                                                  snap.data?.inSeconds ?? 0)),
                                          tStyle: theme
                                              .extension<
                                                  TextStyleThemeExtension>()!
                                              .medium11!,
                                        ),
                                        TextWidget(
                                          textContent: formatDuration(Duration(
                                              seconds: ((_service.totalDuration
                                                          ?.inSeconds ??
                                                      0) -
                                                  (snap.data?.inSeconds ??
                                                      0)))),
                                          tStyle: theme
                                              .extension<
                                                  TextStyleThemeExtension>()!
                                              .medium11!,
                                        ),
                                      ],
                                    );
                                  }),
                              20.hGap,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
      ),
    );
  }
}
