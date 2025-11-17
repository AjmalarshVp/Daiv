import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/reels/data/model/my_reels_model.dart';
import 'package:daiv/module/reels/domain/repositories/reel_repository_impl.dart';
import 'package:daiv/module/reels/presentation/bloc/reel_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';

class MyReelsPlayer extends StatefulWidget {
  const MyReelsPlayer({
    super.key,
    required this.reelContent,
    required this.isLiked,
    required this.likedCount,
    required this.onLike,
  });

  final MyReelContent reelContent;
  final bool isLiked;
  final int likedCount;
  final Function(int id, bool isLike, int count) onLike;

  @override
  State<MyReelsPlayer> createState() => _MyReelsPlayerState();
}

class _MyReelsPlayerState extends State<MyReelsPlayer> {
  late VideoPlayerController controller;
  bool _isSharing = false;
  bool isLiked = false;
  bool isFollow = false;
  bool isExpanded = false;

  final ValueNotifier<double> updateDateDuration = ValueNotifier<double>(0.1);

  final ValueNotifier<bool> isInitialised = ValueNotifier<bool>(false);
  int reelsLikeCount = 0;

  @override
  void initState() {
    super.initState();
    isLiked = widget.isLiked;

    controller = VideoPlayerController.networkUrl(
        Uri.parse(widget.reelContent.reelsVideo.filePath))
      ..initialize();

    controller.play();
    reelsLikeCount = widget.likedCount;
    controller.addListener(() {
      if (controller.value.isInitialized) {
        isInitialised.value = true;

        if (controller.value.position.inSeconds > 0) {
          updateDateDuration.value = controller.value.position.inSeconds /
              controller.value.duration.inSeconds;
        }
      }
    });
  }

  @override
  void dispose() {
    controller.pause();
    controller.dispose();
    updateDateDuration.dispose();
    isInitialised.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalizations = AppLocalizations.of(context)!;

    return Stack(
      children: [
        ValueListenableBuilder<bool>(
            valueListenable: isInitialised,
            builder: (context, value, _) {
              if (value) {
                return Center(
                  child: AspectRatio(
                      aspectRatio: controller.value.aspectRatio,
                      child: VideoPlayer(controller)),
                );
              } else {
                return const SizedBox();
              }
            }),
        Positioned(
          bottom: 20,
          left: 5,
          right: 5,
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundImage: NetworkImage(
                                widget.reelContent.profilePicturePath,
                              ),
                              radius: 18,
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      widget.reelContent.fullName,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    // GestureDetector(
                                    //   onTap: () {
                                    //     setState(() {
                                    //       isFollow = !isFollow;
                                    //     });
                                    //   },
                                    //   child: Container(
                                    //     height: 30.h,
                                    //     width: 90.w,
                                    //     decoration: BoxDecoration(
                                    //       borderRadius: BorderRadius.circular(5),
                                    //       border: Border.all(color: Colors.white),
                                    //     ),
                                    //     alignment: Alignment.center,
                                    //     child: Text(
                                    //       isFollow ? 'Follow' : 'Unfollow',
                                    //       style: const TextStyle(color: Colors.white),
                                    //     ),
                                    //   ),
                                    // )
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    CustomSvgIcons(
                                      icon: SvgIcons.musicIcon,
                                      color: Colors.white,
                                      height: 15,
                                    ),
                                    8.wGap,
                                    Text(
                                      appLocalizations.noAudio,
                                      style: style.regularWhite14?.copyWith(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        GestureDetector(
                          onTap: () => setState(
                            () => isExpanded = !isExpanded,
                          ),
                          child: Text(
                            widget.reelContent.description,
                            maxLines: isExpanded ? null : 1,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Right Section (Action Buttons)
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () {
                          final bloc = ReelBloc(reelApi: ReelApiImpl());
                          if (isLiked) {
                            bloc.add(InteractWithReelEvent(
                                reelId: widget.reelContent.id, isLiked: false));
                            reelsLikeCount--;
                          } else {
                            bloc.add(InteractWithReelEvent(
                                reelId: widget.reelContent.id, isLiked: true));
                            reelsLikeCount++;
                          }

                          widget.onLike.call(widget.reelContent.id,
                              !widget.isLiked, reelsLikeCount);
                          setState(() {
                            isLiked = !isLiked;
                          });
                        },
                        child: Column(
                          children: [
                            if (!isLiked)
                              const Icon(
                                Icons.favorite_border,
                                color: Colors.white,
                              ),
                            if (isLiked)
                              const Icon(
                                Icons.favorite,
                                color: Colors.red,
                              ),
                            const SizedBox(height: 4),
                            Text(
                              reelsLikeCount.toString(),
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ),
                      20.hGap,
                      GestureDetector(
                        onTap: () async {
                          if (!_isSharing) {
                            setState(() {
                              _isSharing = true;
                            });
                            await Share.share(
                                appLocalizations.reelShareTemplates(widget.reelContent.id));
                            setState(() {
                              _isSharing = false;
                            });
                          }
                        },
                        child: const Icon(
                          Icons.share_outlined,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      20.hGap,
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (ctx) => CustomBottomSheetContent(
                              outerPadding: EdgeInsets.zero,
                              widget: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 50,
                                    height: 5,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.grey,
                                    ),
                                  ),
                                  30.hGap,
                                  GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap: () {
                                      context.pop();
                                      showModalBottomSheet(
                                        context: context,
                                        builder: (ctx) =>
                                            CustomBottomSheetContent(
                                          outerPadding: EdgeInsets.zero,
                                          widget: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Container(
                                                width: 50,
                                                height: 5,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                   color: Colors.grey,
                                                ),
                                              ),
                                              10.hGap,
                                              Text(
                                                appLocalizations
                                                    .areYouSureDelete,
                                                style: style.bold14,
                                              ),
                                              20.hGap,
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: CommonElevatedButton(
                                                      shadow: true,
                                                      label: appLocalizations
                                                          .delete,
                                                      onPressed: () {
                                                        final bloc = ReelBloc(
                                                            reelApi:
                                                                ReelApiImpl());
                                                        bloc.add(DeleteReel(
                                                            id: widget
                                                                .reelContent
                                                                .id));
                                                        context.pop();
                                                        context.pop();
                                                      },
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              5.hGap,
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: CommonElevatedButton(
                                                      onPressed: () =>
                                                          context.pop(),
                                                      shadow: true,
                                                      // isBorderEnable: true,
                                                      label: appLocalizations
                                                          .cancel,
                                                      bgColor:
                                                          Color(0xffFFFFFF),
                                                      textColor: Colors.black,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                    child: Row(
                                      children: [
                                        CustomSvgIcons(
                                            icon: SvgIcons.deleteIcon),
                                        5.wGap,
                                        Text(appLocalizations.deleteClip,
                                            style: style.bold14),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        child: const Icon(
                          Icons.more_horiz,
                          size: 28,
                          color: Colors.white,
                        ),
                      ),
                      70.hGap,
                    ],
                  ),
                ],
              ),
              10.hGap,
              Row(
                children: [
                  Expanded(
                    child: ValueListenableBuilder(
                        valueListenable: updateDateDuration,
                        builder: (context, value, _) {
                          return LinearProgressIndicator(
                            color: const Color(0xFFCD9738),
                            value: value,
                            backgroundColor: Colors.white,
                          );
                        }),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
