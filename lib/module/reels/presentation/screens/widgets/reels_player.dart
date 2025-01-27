import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/reels/data/model/reels_model.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';

class ReelsPlayer extends StatefulWidget {
  const ReelsPlayer(
      {super.key,
      required this.reelContent,
      required this.player,
      required this.onLike});

  final Function(VideoPlayerController contro) player;
  final Function(int id) onLike;
  final ReelContent reelContent;

  @override
  State<ReelsPlayer> createState() => _ReelsPlayerState();
}

class _ReelsPlayerState extends State<ReelsPlayer> {
  late VideoPlayerController controller;
  bool _isSharing = false;
  bool isLiked = false;
  bool isFollow = false;
  bool isExpanded = false;
  int? selectedIndex;

  final ValueNotifier<double> updateDateDuration = ValueNotifier<double>(0.1);

  final ValueNotifier<bool> isInitialised = ValueNotifier<bool>(false);
  final ValueNotifier<String> selectedVal = ValueNotifier<String>('');
  final List<String> report = [
    'Irrelevant ',
    'I just don' 't like',
    'Unwanted content,',
    'Scam, fraud or spam',
    'Violence, hate or explorition',
  ];

  // void _shareContent() {
  //   if (!_hasShared) {
  //     setState(() {
  //       _hasShared = true; // Mark as shared
  //     });
  //     Share.share('Check out this cool content!');
  //   }
  // }

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.networkUrl(
        Uri.parse(widget.reelContent.reels.reelsVideo.filePath))
      ..initialize();

    controller.play();
    widget.player.call(controller);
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
    final appLocalizations = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Stack(
      children: [
        ValueListenableBuilder<bool>(
            valueListenable: isInitialised,
            builder: (context, value, _) {
              if (value) {
                return VideoPlayer(controller);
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
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        // onTap: () =>
                        //     widget.onLike.call(widget.reelContent.reels.id),

                        onTap: () {
                          setState(() {
                            isLiked = !isLiked;
                          });
                          widget.onLike.call(widget.reelContent.reels.id);
                        },
                        child: Column(
                          children: [
                            CustomSvgIcons(
                                height: 23.h,
                                icon:
                                    // widget.reelContent.userReelInteraction.liked
                                    isLiked
                                        ? SvgIcons.redHeart
                                        : SvgIcons.whiteHeart),
                            const SizedBox(height: 4),
                            // Text(
                            //   widget.reelContent.reels.likeCount.toString(),
                            //   style: const TextStyle(color: Colors.white),
                            // ),
                            Text(
                              isLiked ? '1' : '0',
                              style: const TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                      20.hGap,
                      GestureDetector(
                        onTap: () async {
                          if (!_isSharing) {
                            _isSharing = true;
                            await Share.share(appLocalizations.otherReelShare);
                            Future.delayed(const Duration(seconds: 1), () {
                              _isSharing = false;
                            });
                          }
                        },
                        child: CustomSvgIcons(
                          height: 23.h,
                          icon: SvgIcons.shareIcon,
                          color: Colors.white,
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
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              5.wGap,
                                              GestureDetector(
                                                onTap: () {
                                                  if (!isFollow) {
                                                    context.pop();
                                                    showCustomBottomSheet(
                                                      context: context,
                                                      message:
                                                          'Following @${widget.reelContent.reels.fullName}',
                                                      description: '',
                                                      icon: Icons
                                                          .check_circle_outline,
                                                      iconColor: Colors.green,
                                                    );
                                                    setState(() {
                                                      isFollow = true;
                                                    });
                                                  } else {
                                                    context.pop();
                                                    showModalBottomSheet(
                                                      context: context,
                                                      builder: (ctx) =>
                                                          CustomBottomSheetContent(
                                                        outerPadding:
                                                            EdgeInsets.zero,
                                                        widget: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Container(
                                                              width: 50,
                                                              height: 5,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            10),
                                                                color:
                                                                    Colors.grey,
                                                              ),
                                                            ),
                                                            10.hGap,
                                                            CircleAvatar(
                                                              backgroundImage: NetworkImage(
                                                                widget.reelContent.reels.profilePicturePath,
                                                              ),
                                                              radius: 28,
                                                            ),
                                                            10.hGap,
                                                            Text(
                                                              'Are you sure you want to unfollow @${widget.reelContent.reels.fullName}?',
                                                              style:
                                                                  style.bold14,
                                                            ),
                                                            20.hGap,
                                                            Row(
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      CommonElevatedButton(
                                                                    shadow:
                                                                        true,
                                                                    label:
                                                                        'Unfollow',
                                                                    onPressed:
                                                                        () {
                                                                      Navigator
                                                                          .pop(
                                                                              ctx);
                                                                      setState(
                                                                          () {
                                                                        isFollow =
                                                                            false;
                                                                      });
                                                                    },
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            15.hGap,
                                                            Row(
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      CommonElevatedButton(
                                                                    onPressed: () =>
                                                                        Navigator.pop(
                                                                            ctx),
                                                                    shadow:
                                                                        true,
                                                                    label:
                                                                        'Cancel',
                                                                    bgColor: Color(
                                                                        0xffFFFFFF),
                                                                    textColor:
                                                                        Colors
                                                                            .black,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                },
                                                child: Text(
                                                  isFollow
                                                      ? 'Unfollow'
                                                      : 'Follow',
                                                  style: const TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      fontFamily:
                                                          'Cabinet Grotest'),
                                                ),
                                              ),
                                            ],
                                          ),

                                          16.hGap,
                                          // GestureDetector(
                                          //   onTap: () {
                                          //     context.pop();
                                          //     showCustomBottomSheet(
                                          //       context: context,
                                          //       message:
                                          //           'Thanks For Your Feedback',
                                          //       description: '',
                                          //       icon:
                                          //           Icons.check_circle_outline,
                                          //       iconColor: Colors.green,
                                          //     );
                                          //   },
                                          //   child: Row(
                                          //     children: [
                                          //       5.wGap,
                                          //       const Text(
                                          //         'Not interested',
                                          //         style: TextStyle(
                                          //             fontSize: 16,
                                          //             fontWeight:
                                          //                 FontWeight.w700,
                                          //             fontFamily:
                                          //                 'Cabinet Grotest'),
                                          //       ),
                                          //     ],
                                          //   ),
                                          // ),
                                          // 16.hGap,
                                          Row(
                                            children: [
                                              5.wGap,
                                              GestureDetector(
                                                onTap: () {
                                                  context.pop();
                                                  showModalBottomSheet(
                                                    context: context,
                                                    builder: (ctx) =>
                                                        CustomBottomSheetContent(
                                                      height: 455.h,
                                                      outerPadding:
                                                          EdgeInsets.zero,
                                                      widget: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Container(
                                                            width: 50,
                                                            height: 5,
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10),
                                                              color:
                                                                  Colors.grey,
                                                            ),
                                                          ),
                                                          30.hGap,
                                                          Text(
                                                            'Report',
                                                            style: theme
                                                                .extension<
                                                                    TextStyleThemeExtension>()!
                                                                .bold16!,
                                                          ),
                                                          10.hGap,
                                                          const Text(
                                                              'Why are you reporting this post?'),
                                                          10.hGap,
                                                          ValueListenableBuilder(
                                                              valueListenable:
                                                                  selectedVal,
                                                              builder: (context,
                                                                  val, _) {
                                                                return SizedBox(
                                                                  height: 200.h,
                                                                  child: ListView
                                                                      .builder(
                                                                          itemCount: report
                                                                              .length,
                                                                          itemBuilder:
                                                                              (context, index) {
                                                                            return GestureDetector(
                                                                              onTap: () {
                                                                                setState(() {
                                                                                  selectedIndex = index;
                                                                                });
                                                                              },
                                                                              child: Container(
                                                                                height: 20.h,
                                                                                margin: EdgeInsets.symmetric(
                                                                                  vertical: 8.h,
                                                                                ),
                                                                                child: Row(
                                                                                  children: [
                                                                                    CustomSvgIcons(icon: selectedIndex == index ? SvgIcons.filledRadioButton : SvgIcons.radioButton),
                                                                                    10.wGap,
                                                                                    Text(
                                                                                      report[index],
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            );
                                                                          }),
                                                                );
                                                              }),
                                                          15.hGap,
                                                          CommonElevatedButton(
                                                              label: 'Submit',
                                                              onPressed: () {
                                                                if (selectedIndex !=
                                                                    null) {
                                                                  context.pop();
                                                                  showCustomBottomSheet(
                                                                    context:
                                                                        context,
                                                                    message:
                                                                        'Thanks For Your Feedback',
                                                                    description:
                                                                        '',
                                                                    icon: Icons
                                                                        .check_circle_outline,
                                                                    iconColor:
                                                                        Colors
                                                                            .green,
                                                                  );
                                                                }
                                                              })
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                },
                                                child: const Text(
                                                  'Report',
                                                  style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      fontFamily:
                                                          'Cabinet Grotest'),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      )),
                                ],
                              ),
                            ),
                          );
                        },
                        child: SizedBox(
                          height: 23.h,
                          width: 23.w,
                          child: CustomSvgIcons(
                            height: 23.h,
                            icon: SvgIcons.horizontalThreeDots,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      20.hGap,
                    ],
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              backgroundImage: NetworkImage(
                                widget.reelContent.reels.profilePicturePath,
                              ),
                              radius: 18,
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.reelContent.reels.fullName,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Row(
                                  children: [
                                    CustomSvgIcons(
                                      icon: SvgIcons.musicIcon,
                                      color: Colors.white,
                                      height: 15,
                                    ),
                                    8.wGap,
                                    SizedBox(
                                      width: 90.w,
                                      child: Text(
                                        "Ganesha Mantra",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: style.regularWhite14?.copyWith(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            GestureDetector(
                              onTap: () {
                                print('Tapped');
                                if (!isFollow) {
                                  // context.pop();
                                  showCustomBottomSheet(
                                    context: context,
                                    message:
                                        'Following @${widget.reelContent.reels.fullName}',
                                    description: '',
                                    icon: Icons.check_circle_outline,
                                    iconColor: Colors.green,
                                  );
                                  setState(() {
                                    isFollow = true;
                                  });
                                } else {
                                  // context.pop();
                                  showModalBottomSheet(
                                    context: context,
                                    builder: (ctx) => CustomBottomSheetContent(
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
                                          CircleAvatar(
                                            backgroundImage: NetworkImage(
                                              widget.reelContent.reels
                                                  .profilePicturePath,
                                            ),
                                            radius: 28,
                                          ),
                                          10.hGap,
                                          Text(
                                            'Are you sure you want to unfollow @${widget.reelContent.reels.fullName}?',
                                            style: style.bold14,
                                          ),
                                          20.hGap,
                                          Row(
                                            children: [
                                              Expanded(
                                                child: CommonElevatedButton(
                                                  shadow: true,
                                                  label: 'Unfollow',
                                                  onPressed: () {
                                                    Navigator.pop(ctx);
                                                    setState(() {
                                                      isFollow = false;
                                                    });
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          15.hGap,
                                          Row(
                                            children: [
                                              Expanded(
                                                child: CommonElevatedButton(
                                                  onPressed: () =>
                                                      Navigator.pop(ctx),
                                                  shadow: true,
                                                  label: 'Cancel',
                                                  bgColor: Color(0xffFFFFFF),
                                                  textColor: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: Container(
                                height: 30.h,
                                width: 90.w,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(color: Colors.white),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  isFollow ? 'Unfollow' : 'Follow',
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 10),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isExpanded = !isExpanded;
                            });
                          },
                          child: Text(
                            widget.reelContent.reels.description,
                            maxLines: isExpanded ? null : 1,
                            // overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Right Section (Action Buttons)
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

  void showCustomBottomSheet({
    required BuildContext context,
    required String message,
    required String description,
    required IconData icon,
    required Color iconColor,
  }) {
    Future.delayed(
      const Duration(seconds: 1),
    ).then(
      (onValue) => context.pop(),
    );

    showModalBottomSheet(
      context: context,
      builder: (ctx) => CustomBottomSheetContent(
        height: 90,
        outerPadding: EdgeInsets.zero,
        widget: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: iconColor),
                SizedBox(width: 8),
                Text(message),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
