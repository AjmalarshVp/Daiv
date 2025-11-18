import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/home_screen/presentation/args/puja_details_args.dart';
import 'package:daiv/module/reels/data/model/reels_model.dart';
import 'package:daiv/module/reels/domain/repositories/reel_repository_impl.dart';
import 'package:daiv/module/reels/presentation/bloc/reel_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';

class ReelsPlayer extends StatefulWidget {
  const ReelsPlayer(
      {super.key,
      required this.reelContent,
      required this.player,
      required this.index,
      required this.onLike,
      required this.favData,
      required this.isLiked,
      required this.reelsCount,
      required this.isAdmin});

  final Function(VideoPlayerController contro) player;
  final Function(int id, bool isLike, int count) onLike;
  final ReelContent reelContent;
  final int index;
  final List<Map<int, bool>> favData;
  final int reelsCount;
  final bool isLiked;
  final bool isAdmin;

  @override
  State<ReelsPlayer> createState() => _ReelsPlayerState();
}

class _ReelsPlayerState extends State<ReelsPlayer> {
  late ReelBloc _bloc;
  late VideoPlayerController controller;
  bool _isSharing = false;
  bool isLiked = false;
  final ValueNotifier<bool> isFollow = ValueNotifier(false);
  bool isExpanded = false;
  int? selectedIndex;
  int currLikeCount = 0;
  bool isAnimationCompleted = false;

  final ValueNotifier<double> updateDateDuration = ValueNotifier<double>(0.1);

  final ValueNotifier<bool> isInitialised = ValueNotifier<bool>(false);
  final ValueNotifier<String> selectedVal = ValueNotifier<String>('');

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
    isFollow.value = widget.reelContent.reels.following;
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

    // isLiked = widget.reelContent.userReelInteraction.liked;
    // currLikeCount = widget.reelContent.reels.likeCount;
    isLiked = widget.isLiked;
    currLikeCount = widget.reelsCount;
    _bloc = ReelBloc(reelApi: ReelApiImpl());
    print(widget.reelsCount);
    print(widget.isLiked);
    print(isLiked);
    print(currLikeCount);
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
    final List<String> report = [
      appLocalizations.irrelevant,
      appLocalizations.iJustDontLike,
      appLocalizations.unwantedContent,
      appLocalizations.scamFraudOrSpam,
    ];
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return BlocProvider(
      create: (context) => _bloc,
      child: Stack(
        children: [
          ValueListenableBuilder<bool>(
            valueListenable: isInitialised,
            builder: (context, value, _) {
              if (value) {
                return VideoPlayer(controller);
              } else {
                return const SizedBox();
              }
            },
          ),
          Positioned(
            bottom: 20,
            left: 5,
            right: 5,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 80,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 100,
                            spreadRadius: 1,
                            color: Colors.transparent.withOpacity(0.15),
                            offset: const Offset(0, 0),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            // onTap: () =>
                            //     widget.onLike.call(widget.reelContent.reels.id),

                            onTap: !AuthService.isLoggedIn
                                ? () {
                                    showLoginPromptDialog(context);
                                  }
                                : () {
                                    final bloc =
                                        ReelBloc(reelApi: ReelApiImpl());
                                    if (isLiked) {
                                      bloc.add(InteractWithReelEvent(
                                          reelId: widget.reelContent.reels.id,
                                          isLiked: false));
                                      currLikeCount--;
                                    } else {
                                      bloc.add(InteractWithReelEvent(
                                          reelId: widget.reelContent.reels.id,
                                          isLiked: true));
                                      currLikeCount++;
                                    }

                                    widget.onLike.call(
                                        widget.reelContent.reels.id,
                                        !widget.isLiked,
                                        currLikeCount);
                                    setState(() {
                                      isLiked = !isLiked;
                                    });
                                  },

                            child: Column(
                              children: [
                                Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    if (isLiked && !isAnimationCompleted)
                                      SizedBox(
                                        height: 55,
                                        width: 55,
                                        child: Lottie.asset(
                                          GifPath.clipFavAnimation,
                                          repeat: false,
                                          onLoaded: (composition) {
                                            Future.delayed(composition.duration,
                                                () {
                                              if (mounted) {
                                                setState(() {
                                                  isAnimationCompleted = true;
                                                });
                                              }
                                            });
                                          },
                                        ),
                                      ),

                                    // Show correct image based on state
                                    if (!isLiked || isAnimationCompleted)
                                      Image.asset(
                                        isLiked
                                            ? AssetsPath.clipLikeIcon
                                            : AssetsPath.clipUnLikeIcon,
                                      ),
                                  ],
                                ),

                                // : CustomSvgIcons(
                                //     height: 23.h,
                                //     icon: SvgIcons.clipUnFavIcon,
                                //   ),
                                // isLiked
                                //     ? SizedBox(
                                //         height: 45,
                                //         width: 45,
                                //         child: Lottie.asset(
                                //           GifPath.clipFavAnimation,
                                //           repeat: false,
                                //         ),
                                //       )
                                //     : CustomSvgIcons(
                                //         height: 23.h,
                                //         icon:
                                //             // // widget.reelContent.userReelInteraction.liked
                                //             // isLiked
                                //             //     ? SvgIcons.clipFavIcon
                                //             //         :
                                //             SvgIcons.clipUnFavIcon),
                                const SizedBox(height: 4),
                                // Text(
                                //   widget.reelContent.reels.likeCount.toString(),
                                //   style: const TextStyle(color: Colors.white),
                                // ),
                                // if (!widget.isAdmin)
                                Text(
                                  currLikeCount.toString(),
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
                                await Share.share(
                                    appLocalizations.otherReelShare(
                                        widget.reelContent.reels.id));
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
                          if (!widget.isAdmin)
                            GestureDetector(
                              onTap: !AuthService.isLoggedIn
                                  ? () {
                                      showLoginPromptDialog(context);
                                    }
                                  : () {
                                      showModalBottomSheet(
                                        context: context,
                                        builder: (ctx) =>
                                            CustomBottomSheetContent(
                                          outerPadding: EdgeInsets.zero,
                                          widget: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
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
                                              30.hGap,
                                              GestureDetector(
                                                  behavior:
                                                      HitTestBehavior.opaque,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      if (!widget.isAdmin)
                                                        Row(
                                                          children: [
                                                            5.wGap,
                                                            ValueListenableBuilder(
                                                                valueListenable:
                                                                    isFollow,
                                                                builder:
                                                                    (context,
                                                                        val,
                                                                        _) {
                                                                  final appLocalization =
                                                                      AppLocalizations.of(
                                                                          context)!; // Initialize here

                                                                  return GestureDetector(
                                                                    onTap: () =>
                                                                        _follow(
                                                                            true,
                                                                            appLocalization),
                                                                    child: Text(
                                                                      val
                                                                          ? appLocalization
                                                                              .unFollow
                                                                          : appLocalization
                                                                              .follow,
                                                                      style: const TextStyle(
                                                                          fontSize:
                                                                              16,
                                                                          fontWeight: FontWeight
                                                                              .w700,
                                                                          fontFamily:
                                                                              'Cabinet Grotest'),
                                                                    ),
                                                                  );
                                                                }),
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
                                                      if (!widget.isAdmin)
                                                        Row(
                                                          children: [
                                                            5.wGap,
                                                            GestureDetector(
                                                              onTap: () {
                                                                context.pop();
                                                                showModalBottomSheet(
                                                                  context:
                                                                      context,
                                                                  builder: (ctx) =>
                                                                      CustomBottomSheetContent(
                                                                    height:
                                                                        455.h,
                                                                    outerPadding:
                                                                        EdgeInsets
                                                                            .zero,
                                                                    widget:
                                                                        Column(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .center,
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .min,
                                                                      children: [
                                                                        Container(
                                                                          width:
                                                                              50,
                                                                          height:
                                                                              5,
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            borderRadius:
                                                                                BorderRadius.circular(10),
                                                                            color:
                                                                                Colors.grey,
                                                                          ),
                                                                        ),
                                                                        30.hGap,
                                                                        Text(
                                                                          appLocalizations
                                                                              .report,
                                                                          style: theme
                                                                              .extension<TextStyleThemeExtension>()!
                                                                              .bold16!,
                                                                        ),
                                                                        10.hGap,
                                                                        Text(appLocalizations
                                                                            .whyAreYouReportingThisPost),
                                                                        10.hGap,
                                                                        ValueListenableBuilder(
                                                                            valueListenable:
                                                                                selectedVal,
                                                                            builder: (context,
                                                                                val,
                                                                                _) {
                                                                              return SizedBox(
                                                                                height: 200.h,
                                                                                child: ListView.builder(
                                                                                    itemCount: report.length,
                                                                                    itemBuilder: (context, index) {
                                                                                      return GestureDetector(
                                                                                        onTap: () {
                                                                                          selectedVal.value = index.toString();
                                                                                        },
                                                                                        child: Container(
                                                                                          margin: EdgeInsets.symmetric(
                                                                                            vertical: 8.h,
                                                                                          ),
                                                                                          child: Row(
                                                                                            children: [
                                                                                              CustomSvgIcons(icon: val == index.toString() ? SvgIcons.filledRadioButton : SvgIcons.radioButton),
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
                                                                            label:
                                                                                appLocalizations.submit,
                                                                            onPressed: () {
                                                                              if (selectedVal.value != '') {
                                                                                context.pop();
                                                                                showCustomBottomSheet(
                                                                                  context: context,
                                                                                  message: appLocalizations.thanksForYourFeedback,
                                                                                  description: '',
                                                                                  icon: Icons.check_circle_outline,
                                                                                  iconColor: Colors.green,
                                                                                );
                                                                              }
                                                                            })
                                                                      ],
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                              child: Text(
                                                                appLocalizations
                                                                    .report,
                                                                style: const TextStyle(
                                                                    fontSize:
                                                                        16,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w700,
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
                    ),
                  ],
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Container(
                        width: 80,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 100,
                              spreadRadius: 1,
                              color: Colors.transparent.withOpacity(0.15),
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: !AuthService.isLoggedIn
                                      ? () {
                                          showLoginPromptDialog(context);
                                        }
                                      : () => context.push(
                                          Routes.otherProfileLandingScreen,
                                          extra: widget
                                              .reelContent.reels.createdBy),
                                  child: CircleAvatar(
                                    backgroundImage: widget.isAdmin
                                        ? const AssetImage(AssetsPath.daivLogo)
                                        : NetworkImage(
                                            widget.reelContent.reels
                                                .profilePicturePath,
                                          ),
                                    radius: 18,
                                  ),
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
                                            "User Audio",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style:
                                                style.regularWhite14?.copyWith(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                !widget.isAdmin
                                    ? BlocListener<ReelBloc, ReelState>(
                                        listener: (context, state) {
                                          if (state is FollowState) {
                                            isFollow.value = state.res;
                                            if (state.res) {
                                              if (state.isPopUp) {
                                                context.pop();
                                              }

                                              showCustomBottomSheet(
                                                context: context,
                                                message:
                                                    '${appLocalizations.following} @${widget.reelContent.reels.fullName}',
                                                description: '',
                                                icon:
                                                    Icons.check_circle_outline,
                                                iconColor: Colors.green,
                                              );
                                            }
                                            if (state.isPopUp && !state.res) {
                                              context.pop();
                                            }
                                          }
                                        },
                                        child: ValueListenableBuilder(
                                            valueListenable: isFollow,
                                            builder: (context, val, _) {
                                              return GestureDetector(
                                                onTap: !AuthService.isLoggedIn
                                                    ? () {
                                                        showLoginPromptDialog(
                                                            context);
                                                      }
                                                    : () => widget.isAdmin
                                                        ? () {}
                                                        : _follow(false,
                                                            appLocalizations),
                                                child: Container(
                                                  height: 30.h,
                                                  width: 90.w,
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 5.w),
                                                  decoration: BoxDecoration(
                                                    image: !val
                                                        ? const DecorationImage(
                                                            image: AssetImage(
                                                                AssetsPath
                                                                    .goldenButtonBG))
                                                        : null,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),

                                                    boxShadow: [
                                                      BoxShadow(
                                                        blurRadius: 100,
                                                        spreadRadius: 1,
                                                        color: Colors
                                                            .transparent
                                                            .withOpacity(0.15),
                                                        offset:
                                                            const Offset(0, 0),
                                                      ),
                                                    ],

                                                    // border:
                                                    //     Border.all(color: Colors.white),
                                                  ),
                                                  alignment: Alignment.center,
                                                  child: Text(
                                                    val
                                                        ? appLocalizations
                                                            .following
                                                        : appLocalizations
                                                            .follow,
                                                    style: TextStyle(
                                                        color: val
                                                            ? Colors.white
                                                            : Colors.black),
                                                  ),
                                                ),
                                              );
                                            }),
                                      )
                                    : GestureDetector(
                                        onTap: !AuthService.isLoggedIn
                                            ? () {
                                                showLoginPromptDialog(context);
                                              }
                                            : () {
                                                controller.pause();
                                                context
                                                    .push(
                                                        Routes
                                                            .homePujaDetailsScreen,
                                                        extra: PujaDetailsArgs(
                                                            id: widget
                                                                    .reelContent
                                                                    .reels
                                                                    .pujaId ??
                                                                0,
                                                            title: widget
                                                                    .reelContent
                                                                    .reels
                                                                    .fullName ??
                                                                ""))
                                                    .then(
                                                      (value) =>
                                                          controller.play(),
                                                    );
                                              },
                                        child: Container(
                                          height: 30.h,
                                          width: 90.w,
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 5.w),
                                          decoration: BoxDecoration(
                                            image: const DecorationImage(
                                                image: AssetImage(
                                                    AssetsPath.goldenButtonBG)),

                                            borderRadius:
                                                BorderRadius.circular(5),

                                            boxShadow: [
                                              BoxShadow(
                                                blurRadius: 100,
                                                spreadRadius: 1,
                                                color: Colors.transparent
                                                    .withOpacity(0.15),
                                                offset: const Offset(0, 0),
                                              ),
                                            ],

                                            // border:
                                            //     Border.all(color: Colors.white),
                                          ),
                                          alignment: Alignment.center,
                                          child: const Text(
                                            "Book Now",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 10,
                                                fontWeight: FontWeight.w600),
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
      ),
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

  _follow(bool isPop, AppLocalizations appLocalizations) {
    if (isFollow.value) {
      showModalBottomSheet(
          context: context,
          builder: (ctx) {
            final style =
                Theme.of(context).extension<TextStyleThemeExtension>()!;
            return CustomBottomSheetContent(
              outerPadding: EdgeInsets.zero,
              widget: Column(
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
                  10.hGap,
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                      widget.reelContent.reels.profilePicturePath,
                    ),
                    radius: 28,
                  ),
                  10.hGap,
                  Text(
                    '${appLocalizations.areYouSureYouWantToUnfollow} @${widget.reelContent.reels.fullName}?',
                    style: style.bold14,
                  ),
                  20.hGap,
                  Row(
                    children: [
                      Expanded(
                        child: CommonElevatedButton(
                          shadow: true,
                          label: appLocalizations.unFollow,
                          onPressed: () {
                            context.pop();
                            // context.pop();
                            _bloc.add(FollowUnFollow(
                                id: widget.reelContent.reels.createdBy,
                                isPopUp: isPop));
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
                          onPressed: () => context.pop(),
                          shadow: true,
                          label: appLocalizations.cancel,
                          bgColor: const Color(0xffFFFFFF),
                          textColor: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          });
    } else {
      _bloc.add(FollowUnFollow(
          id: widget.reelContent.reels.createdBy, isPopUp: isPop));
    }
  }
}
