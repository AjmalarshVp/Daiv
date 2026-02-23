// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/core/network/auth_service.dart';
// import 'package:daiv/module/home_screen/presentation/args/puja_details_args.dart';
// import 'package:daiv/module/reels/data/model/reels_model.dart';
// import 'package:daiv/module/reels/domain/repositories/reel_repository_impl.dart';
// import 'package:daiv/module/reels/presentation/bloc/reel_bloc.dart';
// import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
// import 'package:daiv/utils/common_widgets/custom_button.dart';
// import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
// import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
// import 'package:daiv/utils/constants/assets_path.dart';
// import 'package:daiv/utils/constants/routes_name.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:go_router/go_router.dart';
// import 'package:lottie/lottie.dart';
// import 'package:share_plus/share_plus.dart';
// import 'package:video_player/video_player.dart';
//
// // class ReelsPlayer extends StatefulWidget {
// //   const ReelsPlayer(
// //       {super.key,
// //       required this.reelContent,
// //       required this.player,
// //       required this.index,
// //       required this.onLike,
// //       required this.favData,
// //       required this.isLiked,
// //       required this.reelsCount,
// //       required this.isAdmin});
// //
// //   final Function(VideoPlayerController contro) player;
// //   final Function(int id, bool isLike, int count) onLike;
// //   final ReelContent reelContent;
// //   final int index;
// //   final List<Map<int, bool>> favData;
// //   final int reelsCount;
// //   final bool isLiked;
// //   final bool isAdmin;
// //
// //   @override
// //   State<ReelsPlayer> createState() => _ReelsPlayerState();
// // }
// //
// // class _ReelsPlayerState extends State<ReelsPlayer> {
// //   late ReelBloc _bloc;
// //   late VideoPlayerController controller;
// //   bool _isSharing = false;
// //   bool isLiked = false;
// //   final ValueNotifier<bool> isFollow = ValueNotifier(false);
// //   bool isExpanded = false;
// //   int? selectedIndex;
// //   int currLikeCount = 0;
// //   bool isAnimationCompleted = false;
// //
// //   final ValueNotifier<double> updateDateDuration = ValueNotifier<double>(0.1);
// //
// //   final ValueNotifier<bool> isInitialised = ValueNotifier<bool>(false);
// //   final ValueNotifier<String> selectedVal = ValueNotifier<String>('');
// //
// //   // void _shareContent() {
// //   //   if (!_hasShared) {
// //   //     setState(() {
// //   //       _hasShared = true; // Mark as shared
// //   //     });
// //   //     Share.share('Check out this cool content!');
// //   //   }
// //   // }
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     controller = VideoPlayerController.networkUrl(
// //         Uri.parse(widget.reelContent.reels.reelsVideo.filePath))
// //       ..initialize();
// //     isFollow.value = widget.reelContent.reels.following;
// //     controller.play();
// //     widget.player.call(controller);
// //     controller.addListener(() {
// //       if (controller.value.isInitialized) {
// //         isInitialised.value = true;
// //
// //         if (controller.value.position.inSeconds > 0) {
// //           updateDateDuration.value = controller.value.position.inSeconds /
// //               controller.value.duration.inSeconds;
// //         }
// //       }
// //     });
// //
// //     // isLiked = widget.reelContent.userReelInteraction.liked;
// //     // currLikeCount = widget.reelContent.reels.likeCount;
// //     isLiked = widget.isLiked;
// //     currLikeCount = widget.reelsCount;
// //     _bloc = ReelBloc(reelApi: ReelApiImpl());
// //     print(widget.reelsCount);
// //     print(widget.isLiked);
// //     print(isLiked);
// //     print(currLikeCount);
// //   }
// //
// //   @override
// //   void dispose() {
// //     controller.pause();
// //     controller.dispose();
// //     updateDateDuration.dispose();
// //     isInitialised.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final appLocalizations = AppLocalizations.of(context)!;
// //     final List<String> report = [
// //       appLocalizations.irrelevant,
// //       appLocalizations.iJustDontLike,
// //       appLocalizations.unwantedContent,
// //       appLocalizations.scamFraudOrSpam,
// //     ];
// //     final theme = Theme.of(context);
// //     final style = theme.extension<TextStyleThemeExtension>()!;
// //     return BlocProvider(
// //       create: (context) => _bloc,
// //       child: Stack(
// //         children: [
// //           ValueListenableBuilder<bool>(
// //             valueListenable: isInitialised,
// //             builder: (context, value, _) {
// //               if (value) {
// //                 return VideoPlayer(controller);
// //               } else {
// //                 return const SizedBox();
// //               }
// //             },
// //           ),
// //           Positioned(
// //             bottom: 20,
// //             left: 5,
// //             right: 5,
// //             child: Column(
// //               children: [
// //                 Row(
// //                   mainAxisAlignment: MainAxisAlignment.end,
// //                   children: [
// //                     Container(
// //                       width: 80,
// //                       decoration: BoxDecoration(
// //                         boxShadow: [
// //                           BoxShadow(
// //                             blurRadius: 100,
// //                             spreadRadius: 1,
// //                             color: Colors.transparent.withOpacity(0.15),
// //                             offset: const Offset(0, 0),
// //                           ),
// //                         ],
// //                       ),
// //                       child: Column(
// //                         mainAxisSize: MainAxisSize.min,
// //                         children: [
// //                           GestureDetector(
// //                             // onTap: () =>
// //                             //     widget.onLike.call(widget.reelContent.reels.id),
// //
// //                             onTap: !AuthService.isLoggedIn
// //                                 ? () {
// //                                     showLoginPromptDialog(context);
// //                                   }
// //                                 : () {
// //                                     final bloc =
// //                                         ReelBloc(reelApi: ReelApiImpl());
// //                                     if (isLiked) {
// //                                       bloc.add(InteractWithReelEvent(
// //                                           reelId: widget.reelContent.reels.id,
// //                                           isLiked: false));
// //                                       currLikeCount--;
// //                                     } else {
// //                                       bloc.add(InteractWithReelEvent(
// //                                           reelId: widget.reelContent.reels.id,
// //                                           isLiked: true));
// //                                       currLikeCount++;
// //                                     }
// //
// //                                     widget.onLike.call(
// //                                         widget.reelContent.reels.id,
// //                                         !widget.isLiked,
// //                                         currLikeCount);
// //                                     setState(() {
// //                                       isLiked = !isLiked;
// //                                     });
// //                                   },
// //
// //                             child: Column(
// //                               children: [
// //                                 Stack(
// //                                   alignment: Alignment.center,
// //                                   children: [
// //                                     if (isLiked && !isAnimationCompleted)
// //                                       SizedBox(
// //                                         height: 55,
// //                                         width: 55,
// //                                         child: Lottie.asset(
// //                                           GifPath.clipFavAnimation,
// //                                           repeat: false,
// //                                           onLoaded: (composition) {
// //                                             Future.delayed(composition.duration,
// //                                                 () {
// //                                               if (mounted) {
// //                                                 setState(() {
// //                                                   isAnimationCompleted = true;
// //                                                 });
// //                                               }
// //                                             });
// //                                           },
// //                                         ),
// //                                       ),
// //
// //                                     // Show correct image based on state
// //                                     if (!isLiked || isAnimationCompleted)
// //                                       Image.asset(
// //                                         isLiked
// //                                             ? AssetsPath.clipLikeIcon
// //                                             : AssetsPath.clipUnLikeIcon,
// //                                       ),
// //                                   ],
// //                                 ),
// //
// //                                 // : CustomSvgIcons(
// //                                 //     height: 23.h,
// //                                 //     icon: SvgIcons.clipUnFavIcon,
// //                                 //   ),
// //                                 // isLiked
// //                                 //     ? SizedBox(
// //                                 //         height: 45,
// //                                 //         width: 45,
// //                                 //         child: Lottie.asset(
// //                                 //           GifPath.clipFavAnimation,
// //                                 //           repeat: false,
// //                                 //         ),
// //                                 //       )
// //                                 //     : CustomSvgIcons(
// //                                 //         height: 23.h,
// //                                 //         icon:
// //                                 //             // // widget.reelContent.userReelInteraction.liked
// //                                 //             // isLiked
// //                                 //             //     ? SvgIcons.clipFavIcon
// //                                 //             //         :
// //                                 //             SvgIcons.clipUnFavIcon),
// //                                 const SizedBox(height: 4),
// //                                 // Text(
// //                                 //   widget.reelContent.reels.likeCount.toString(),
// //                                 //   style: const TextStyle(color: Colors.white),
// //                                 // ),
// //                                 // if (!widget.isAdmin)
// //                                 Text(
// //                                   currLikeCount.toString(),
// //                                   style: const TextStyle(color: Colors.white),
// //                                 ),
// //                               ],
// //                             ),
// //                           ),
// //                           20.hGap,
// //                           GestureDetector(
// //                             onTap: () async {
// //                               if (!_isSharing) {
// //                                 _isSharing = true;
// //                                 await Share.share(
// //                                     appLocalizations.otherReelShare(
// //                                         widget.reelContent.reels.id));
// //                                 Future.delayed(const Duration(seconds: 1), () {
// //                                   _isSharing = false;
// //                                 });
// //                               }
// //                             },
// //                             child: CustomSvgIcons(
// //                               height: 23.h,
// //                               icon: SvgIcons.shareIcon,
// //                               color: Colors.white,
// //                             ),
// //                           ),
// //                           20.hGap,
// //                           if (!widget.isAdmin)
// //                             GestureDetector(
// //                               onTap: !AuthService.isLoggedIn
// //                                   ? () {
// //                                       showLoginPromptDialog(context);
// //                                     }
// //                                   : () {
// //                                       showModalBottomSheet(
// //                                         context: context,
// //                                         builder: (ctx) =>
// //                                             CustomBottomSheetContent(
// //                                           outerPadding: EdgeInsets.zero,
// //                                           widget: Column(
// //                                             mainAxisAlignment:
// //                                                 MainAxisAlignment.start,
// //                                             mainAxisSize: MainAxisSize.min,
// //                                             children: [
// //                                               Container(
// //                                                 width: 50,
// //                                                 height: 5,
// //                                                 decoration: BoxDecoration(
// //                                                   borderRadius:
// //                                                       BorderRadius.circular(10),
// //                                                   color: Colors.grey,
// //                                                 ),
// //                                               ),
// //                                               30.hGap,
// //                                               GestureDetector(
// //                                                   behavior:
// //                                                       HitTestBehavior.opaque,
// //                                                   child: Column(
// //                                                     crossAxisAlignment:
// //                                                         CrossAxisAlignment
// //                                                             .start,
// //                                                     children: [
// //                                                       if (!widget.isAdmin)
// //                                                         Row(
// //                                                           children: [
// //                                                             5.wGap,
// //                                                             ValueListenableBuilder(
// //                                                                 valueListenable:
// //                                                                     isFollow,
// //                                                                 builder:
// //                                                                     (context,
// //                                                                         val,
// //                                                                         _) {
// //                                                                   final appLocalization =
// //                                                                       AppLocalizations.of(
// //                                                                           context)!; // Initialize here
// //
// //                                                                   return GestureDetector(
// //                                                                     onTap: () =>
// //                                                                         _follow(
// //                                                                             true,
// //                                                                             appLocalization),
// //                                                                     child: Text(
// //                                                                       val
// //                                                                           ? appLocalization
// //                                                                               .unFollow
// //                                                                           : appLocalization
// //                                                                               .follow,
// //                                                                       style: const TextStyle(
// //                                                                           fontSize:
// //                                                                               16,
// //                                                                           fontWeight: FontWeight
// //                                                                               .w700,
// //                                                                           fontFamily:
// //                                                                               'Cabinet Grotest'),
// //                                                                     ),
// //                                                                   );
// //                                                                 }),
// //                                                           ],
// //                                                         ),
// //
// //                                                       16.hGap,
// //                                                       // GestureDetector(
// //                                                       //   onTap: () {
// //                                                       //     context.pop();
// //                                                       //     showCustomBottomSheet(
// //                                                       //       context: context,
// //                                                       //       message:
// //                                                       //           'Thanks For Your Feedback',
// //                                                       //       description: '',
// //                                                       //       icon:
// //                                                       //           Icons.check_circle_outline,
// //                                                       //       iconColor: Colors.green,
// //                                                       //     );
// //                                                       //   },
// //                                                       //   child: Row(
// //                                                       //     children: [
// //                                                       //       5.wGap,
// //                                                       //       const Text(
// //                                                       //         'Not interested',
// //                                                       //         style: TextStyle(
// //                                                       //             fontSize: 16,
// //                                                       //             fontWeight:
// //                                                       //                 FontWeight.w700,
// //                                                       //             fontFamily:
// //                                                       //                 'Cabinet Grotest'),
// //                                                       //       ),
// //                                                       //     ],
// //                                                       //   ),
// //                                                       // ),
// //                                                       // 16.hGap,
// //                                                       if (!widget.isAdmin)
// //                                                         Row(
// //                                                           children: [
// //                                                             5.wGap,
// //                                                             GestureDetector(
// //                                                               onTap: () {
// //                                                                 context.pop();
// //                                                                 showModalBottomSheet(
// //                                                                   context:
// //                                                                       context,
// //                                                                   builder: (ctx) =>
// //                                                                       CustomBottomSheetContent(
// //                                                                     height:
// //                                                                         455.h,
// //                                                                     outerPadding:
// //                                                                         EdgeInsets
// //                                                                             .zero,
// //                                                                     widget:
// //                                                                         Column(
// //                                                                       mainAxisAlignment:
// //                                                                           MainAxisAlignment
// //                                                                               .start,
// //                                                                       crossAxisAlignment:
// //                                                                           CrossAxisAlignment
// //                                                                               .center,
// //                                                                       mainAxisSize:
// //                                                                           MainAxisSize
// //                                                                               .min,
// //                                                                       children: [
// //                                                                         Container(
// //                                                                           width:
// //                                                                               50,
// //                                                                           height:
// //                                                                               5,
// //                                                                           decoration:
// //                                                                               BoxDecoration(
// //                                                                             borderRadius:
// //                                                                                 BorderRadius.circular(10),
// //                                                                             color:
// //                                                                                 Colors.grey,
// //                                                                           ),
// //                                                                         ),
// //                                                                         30.hGap,
// //                                                                         Text(
// //                                                                           appLocalizations
// //                                                                               .report,
// //                                                                           style: theme
// //                                                                               .extension<TextStyleThemeExtension>()!
// //                                                                               .bold16!,
// //                                                                         ),
// //                                                                         10.hGap,
// //                                                                         Text(appLocalizations
// //                                                                             .whyAreYouReportingThisPost),
// //                                                                         10.hGap,
// //                                                                         ValueListenableBuilder(
// //                                                                             valueListenable:
// //                                                                                 selectedVal,
// //                                                                             builder: (context,
// //                                                                                 val,
// //                                                                                 _) {
// //                                                                               return SizedBox(
// //                                                                                 height: 200.h,
// //                                                                                 child: ListView.builder(
// //                                                                                     itemCount: report.length,
// //                                                                                     itemBuilder: (context, index) {
// //                                                                                       return GestureDetector(
// //                                                                                         onTap: () {
// //                                                                                           selectedVal.value = index.toString();
// //                                                                                         },
// //                                                                                         child: Container(
// //                                                                                           margin: EdgeInsets.symmetric(
// //                                                                                             vertical: 8.h,
// //                                                                                           ),
// //                                                                                           child: Row(
// //                                                                                             children: [
// //                                                                                               CustomSvgIcons(icon: val == index.toString() ? SvgIcons.filledRadioButton : SvgIcons.radioButton),
// //                                                                                               10.wGap,
// //                                                                                               Text(
// //                                                                                                 report[index],
// //                                                                                               ),
// //                                                                                             ],
// //                                                                                           ),
// //                                                                                         ),
// //                                                                                       );
// //                                                                                     }),
// //                                                                               );
// //                                                                             }),
// //                                                                         15.hGap,
// //                                                                         CommonElevatedButton(
// //                                                                             label:
// //                                                                                 appLocalizations.submit,
// //                                                                             onPressed: () {
// //                                                                               if (selectedVal.value != '') {
// //                                                                                 context.pop();
// //                                                                                 showCustomBottomSheet(
// //                                                                                   context: context,
// //                                                                                   message: appLocalizations.thanksForYourFeedback,
// //                                                                                   description: '',
// //                                                                                   icon: Icons.check_circle_outline,
// //                                                                                   iconColor: Colors.green,
// //                                                                                 );
// //                                                                               }
// //                                                                             })
// //                                                                       ],
// //                                                                     ),
// //                                                                   ),
// //                                                                 );
// //                                                               },
// //                                                               child: Text(
// //                                                                 appLocalizations
// //                                                                     .report,
// //                                                                 style: const TextStyle(
// //                                                                     fontSize:
// //                                                                         16,
// //                                                                     fontWeight:
// //                                                                         FontWeight
// //                                                                             .w700,
// //                                                                     fontFamily:
// //                                                                         'Cabinet Grotest'),
// //                                                               ),
// //                                                             ),
// //                                                           ],
// //                                                         ),
// //                                                     ],
// //                                                   )),
// //                                             ],
// //                                           ),
// //                                         ),
// //                                       );
// //                                     },
// //                               child: SizedBox(
// //                                 height: 23.h,
// //                                 width: 23.w,
// //                                 child: CustomSvgIcons(
// //                                   height: 23.h,
// //                                   icon: SvgIcons.horizontalThreeDots,
// //                                   color: Colors.white,
// //                                 ),
// //                               ),
// //                             ),
// //                           20.hGap,
// //                         ],
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //                 Row(
// //                   crossAxisAlignment: CrossAxisAlignment.end,
// //                   children: [
// //                     Expanded(
// //                       child: Container(
// //                         width: 80,
// //                         decoration: BoxDecoration(
// //                           boxShadow: [
// //                             BoxShadow(
// //                               blurRadius: 100,
// //                               spreadRadius: 1,
// //                               color: Colors.transparent.withOpacity(0.15),
// //                               offset: const Offset(0, 0),
// //                             ),
// //                           ],
// //                         ),
// //                         child: Column(
// //                           crossAxisAlignment: CrossAxisAlignment.start,
// //                           mainAxisSize: MainAxisSize.min,
// //                           children: [
// //                             Row(
// //                               mainAxisAlignment: MainAxisAlignment.start,
// //                               children: [
// //                                 GestureDetector(
// //                                   onTap: !AuthService.isLoggedIn
// //                                       ? () {
// //                                           showLoginPromptDialog(context);
// //                                         }
// //                                       : () => context.push(
// //                                           Routes.otherProfileLandingScreen,
// //                                           extra: widget
// //                                               .reelContent.reels.createdBy),
// //                                   child: CircleAvatar(
// //                                     backgroundImage: widget.isAdmin
// //                                         ? const AssetImage(AssetsPath.daivLogo)
// //                                         : NetworkImage(
// //                                             widget.reelContent.reels
// //                                                 .profilePicturePath,
// //                                           ),
// //                                     radius: 18,
// //                                   ),
// //                                 ),
// //                                 const SizedBox(width: 10),
// //                                 Column(
// //                                   crossAxisAlignment: CrossAxisAlignment.start,
// //                                   children: [
// //                                     Text(
// //                                       widget.reelContent.reels.fullName,
// //                                       style: const TextStyle(
// //                                         color: Colors.white,
// //                                         fontWeight: FontWeight.bold,
// //                                       ),
// //                                     ),
// //                                     Row(
// //                                       children: [
// //                                         CustomSvgIcons(
// //                                           icon: SvgIcons.musicIcon,
// //                                           color: Colors.white,
// //                                           height: 15,
// //                                         ),
// //                                         8.wGap,
// //                                         SizedBox(
// //                                           width: 90.w,
// //                                           child: Text(
// //                                             "User Audio",
// //                                             maxLines: 1,
// //                                             overflow: TextOverflow.ellipsis,
// //                                             style:
// //                                                 style.regularWhite14?.copyWith(
// //                                               color: Colors.white,
// //                                             ),
// //                                           ),
// //                                         ),
// //                                       ],
// //                                     ),
// //                                   ],
// //                                 ),
// //                                 const SizedBox(height: 2),
// //                                 !widget.isAdmin
// //                                     ? BlocListener<ReelBloc, ReelState>(
// //                                         listener: (context, state) {
// //                                           if (state is FollowState) {
// //                                             isFollow.value = state.res;
// //                                             if (state.res) {
// //                                               if (state.isPopUp) {
// //                                                 context.pop();
// //                                               }
// //
// //                                               showCustomBottomSheet(
// //                                                 context: context,
// //                                                 message:
// //                                                     '${appLocalizations.following} @${widget.reelContent.reels.fullName}',
// //                                                 description: '',
// //                                                 icon:
// //                                                     Icons.check_circle_outline,
// //                                                 iconColor: Colors.green,
// //                                               );
// //                                             }
// //                                             if (state.isPopUp && !state.res) {
// //                                               context.pop();
// //                                             }
// //                                           }
// //                                         },
// //                                         child: ValueListenableBuilder(
// //                                             valueListenable: isFollow,
// //                                             builder: (context, val, _) {
// //                                               return GestureDetector(
// //                                                 onTap: !AuthService.isLoggedIn
// //                                                     ? () {
// //                                                         showLoginPromptDialog(
// //                                                             context);
// //                                                       }
// //                                                     : () => widget.isAdmin
// //                                                         ? () {}
// //                                                         : _follow(false,
// //                                                             appLocalizations),
// //                                                 child: Container(
// //                                                   height: 30.h,
// //                                                   width: 90.w,
// //                                                   padding: EdgeInsets.symmetric(
// //                                                       horizontal: 5.w),
// //                                                   decoration: BoxDecoration(
// //                                                     image: !val
// //                                                         ? const DecorationImage(
// //                                                             image: AssetImage(
// //                                                                 AssetsPath
// //                                                                     .goldenButtonBG))
// //                                                         : null,
// //                                                     borderRadius:
// //                                                         BorderRadius.circular(
// //                                                             5),
// //
// //                                                     boxShadow: [
// //                                                       BoxShadow(
// //                                                         blurRadius: 100,
// //                                                         spreadRadius: 1,
// //                                                         color: Colors
// //                                                             .transparent
// //                                                             .withOpacity(0.15),
// //                                                         offset:
// //                                                             const Offset(0, 0),
// //                                                       ),
// //                                                     ],
// //
// //                                                     // border:
// //                                                     //     Border.all(color: Colors.white),
// //                                                   ),
// //                                                   alignment: Alignment.center,
// //                                                   child: Text(
// //                                                     val
// //                                                         ? appLocalizations
// //                                                             .following
// //                                                         : appLocalizations
// //                                                             .follow,
// //                                                     style: TextStyle(
// //                                                         color: val
// //                                                             ? Colors.white
// //                                                             : Colors.black),
// //                                                   ),
// //                                                 ),
// //                                               );
// //                                             }),
// //                                       )
// //                                     : GestureDetector(
// //                                         onTap: !AuthService.isLoggedIn
// //                                             ? () {
// //                                                 showLoginPromptDialog(context);
// //                                               }
// //                                             : () {
// //                                                 controller.pause();
// //                                                 context
// //                                                     .push(
// //                                                         Routes
// //                                                             .homePujaDetailsScreen,
// //                                                         extra: PujaDetailsArgs(
// //                                                             id: widget
// //                                                                     .reelContent
// //                                                                     .reels
// //                                                                     .pujaId ??
// //                                                                 0,
// //                                                             title: widget
// //                                                                     .reelContent
// //                                                                     .reels
// //                                                                     .fullName ??
// //                                                                 ""))
// //                                                     .then(
// //                                                       (value) =>
// //                                                           controller.play(),
// //                                                     );
// //                                               },
// //                                         child: Container(
// //                                           height: 30.h,
// //                                           width: 90.w,
// //                                           padding: EdgeInsets.symmetric(
// //                                               horizontal: 5.w),
// //                                           decoration: BoxDecoration(
// //                                             image: const DecorationImage(
// //                                                 image: AssetImage(
// //                                                     AssetsPath.goldenButtonBG)),
// //
// //                                             borderRadius:
// //                                                 BorderRadius.circular(5),
// //
// //                                             boxShadow: [
// //                                               BoxShadow(
// //                                                 blurRadius: 100,
// //                                                 spreadRadius: 1,
// //                                                 color: Colors.transparent
// //                                                     .withOpacity(0.15),
// //                                                 offset: const Offset(0, 0),
// //                                               ),
// //                                             ],
// //
// //                                             // border:
// //                                             //     Border.all(color: Colors.white),
// //                                           ),
// //                                           alignment: Alignment.center,
// //                                           child: const Text(
// //                                             "Book Now",
// //                                             style: TextStyle(
// //                                                 color: Colors.black,
// //                                                 fontSize: 10,
// //                                                 fontWeight: FontWeight.w600),
// //                                           ),
// //                                         ),
// //                                       )
// //                               ],
// //                             ),
// //                             const SizedBox(height: 10),
// //                             GestureDetector(
// //                               onTap: () {
// //                                 setState(() {
// //                                   isExpanded = !isExpanded;
// //                                 });
// //                               },
// //                               child: Text(
// //                                 widget.reelContent.reels.description,
// //                                 maxLines: isExpanded ? null : 1,
// //                                 // overflow: TextOverflow.ellipsis,
// //                                 style: const TextStyle(color: Colors.white),
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     ),
// //                     // Right Section (Action Buttons)
// //                   ],
// //                 ),
// //                 10.hGap,
// //                 Row(
// //                   children: [
// //                     Expanded(
// //                       child: ValueListenableBuilder(
// //                           valueListenable: updateDateDuration,
// //                           builder: (context, value, _) {
// //                             return LinearProgressIndicator(
// //                               color: const Color(0xFFCD9738),
// //                               value: value,
// //                               backgroundColor: Colors.white,
// //                             );
// //                           }),
// //                     ),
// //                   ],
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   void showCustomBottomSheet({
// //     required BuildContext context,
// //     required String message,
// //     required String description,
// //     required IconData icon,
// //     required Color iconColor,
// //   }) {
// //     Future.delayed(
// //       const Duration(seconds: 1),
// //     ).then(
// //       (onValue) => context.pop(),
// //     );
// //
// //     showModalBottomSheet(
// //       context: context,
// //       builder: (ctx) => CustomBottomSheetContent(
// //         height: 90,
// //         outerPadding: EdgeInsets.zero,
// //         widget: Column(
// //           crossAxisAlignment: CrossAxisAlignment.center,
// //           children: [
// //             Row(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //                 Icon(icon, color: iconColor),
// //                 SizedBox(width: 8),
// //                 Text(message),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   _follow(bool isPop, AppLocalizations appLocalizations) {
// //     if (isFollow.value) {
// //       showModalBottomSheet(
// //           context: context,
// //           builder: (ctx) {
// //             final style =
// //                 Theme.of(context).extension<TextStyleThemeExtension>()!;
// //             return CustomBottomSheetContent(
// //               outerPadding: EdgeInsets.zero,
// //               widget: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   Container(
// //                     width: 50,
// //                     height: 5,
// //                     decoration: BoxDecoration(
// //                       borderRadius: BorderRadius.circular(10),
// //                       color: Colors.grey,
// //                     ),
// //                   ),
// //                   10.hGap,
// //                   CircleAvatar(
// //                     backgroundImage: NetworkImage(
// //                       widget.reelContent.reels.profilePicturePath,
// //                     ),
// //                     radius: 28,
// //                   ),
// //                   10.hGap,
// //                   Text(
// //                     '${appLocalizations.areYouSureYouWantToUnfollow} @${widget.reelContent.reels.fullName}?',
// //                     style: style.bold14,
// //                   ),
// //                   20.hGap,
// //                   Row(
// //                     children: [
// //                       Expanded(
// //                         child: CommonElevatedButton(
// //                           shadow: true,
// //                           label: appLocalizations.unFollow,
// //                           onPressed: () {
// //                             context.pop();
// //                             // context.pop();
// //                             _bloc.add(FollowUnFollow(
// //                                 id: widget.reelContent.reels.createdBy,
// //                                 isPopUp: isPop));
// //                           },
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                   15.hGap,
// //                   Row(
// //                     children: [
// //                       Expanded(
// //                         child: CommonElevatedButton(
// //                           onPressed: () => context.pop(),
// //                           shadow: true,
// //                           label: appLocalizations.cancel,
// //                           bgColor: const Color(0xffFFFFFF),
// //                           textColor: Colors.black,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ],
// //               ),
// //             );
// //           });
// //     } else {
// //       _bloc.add(FollowUnFollow(
// //           id: widget.reelContent.reels.createdBy, isPopUp: isPop));
// //     }
// //   }
// // }
//
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:video_player/video_player.dart';
//
// //
// // class ReelsPlayer extends StatefulWidget {
// //   const ReelsPlayer({
// //     super.key,
// //     required this.reelContent,
// //     required this.controller, // controller is passed by parent (may be null if not ready)
// //     required this.index,
// //     required this.onLike,
// //     required this.isLiked,
// //     required this.reelsCount,
// //     required this.isAdmin,
// //   });
// //
// //   final VideoPlayerController? controller;
// //   final Function(int id, bool isLike, int count) onLike;
// //   final ReelContent reelContent;
// //   final int index;
// //   final int reelsCount;
// //   final bool isLiked;
// //   final bool isAdmin;
// //
// //   @override
// //   State<ReelsPlayer> createState() => _ReelsPlayerState();
// // }
// //
// // class _ReelsPlayerState extends State<ReelsPlayer> {
// //   late ReelBloc _bloc;
// //   bool _isSharing = false;
// //   bool isLikedLocal = false;
// //   int currLikeCount = 0;
// //   bool isAnimationCompleted = true;
// //
// //   // Listeners & ValueNotifiers driven from the parent's controller
// //   final ValueNotifier<bool> isInitialised = ValueNotifier<bool>(false);
// //   final ValueNotifier<double> updateDateDuration = ValueNotifier<double>(0.0);
// //
// //   VoidCallback? _controllerListener;
// //   bool isScrubbing = false;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //
// //     _bloc = ReelBloc(reelApi: ReelApiImpl());
// //
// //     // Initialize local like state from parent-provided props
// //     isLikedLocal = widget.isLiked;
// //     currLikeCount = widget.reelsCount;
// //
// //     // Setup listener for the controller provided by parent
// //     _setupControllerListener();
// //   }
// //
// //   void _setupControllerListener() {
// //     // remove old listener if any
// //     if (_controllerListener != null && widget.controller != null) {
// //       try {
// //         widget.controller!.removeListener(_controllerListener!);
// //       } catch (_) {}
// //     }
// //
// //     if (widget.controller != null) {
// //       _controllerListener = () {
// //         final c = widget.controller!;
// //         if (!mounted) return;
// //         if (c.value.isInitialized) {
// //           isInitialised.value = true;
// //           if (c.value.duration.inSeconds > 0) {
// //             final progress = c.value.position.inMilliseconds /
// //                 c.value.duration.inMilliseconds;
// //             updateDateDuration.value = progress.clamp(0.0, 1.0);
// //           }
// //         } else {
// //           isInitialised.value = false;
// //         }
// //       };
// //
// //       try {
// //         widget.controller!.addListener(_controllerListener!);
// //       } catch (e) {
// //         debugPrint('Failed to add controller listener: $e');
// //       }
// //     } else {
// //       // controller is currently null (not loaded) => ensure not initialized
// //       isInitialised.value = false;
// //       updateDateDuration.value = 0.0;
// //     }
// //   }
// //
// //   @override
// //   void didUpdateWidget(covariant ReelsPlayer oldWidget) {
// //     super.didUpdateWidget(oldWidget);
// //
// //     // If controller instance changed, re-attach listener
// //     if (oldWidget.controller != widget.controller) {
// //       if (oldWidget.controller != null && _controllerListener != null) {
// //         try {
// //           oldWidget.controller!.removeListener(_controllerListener!);
// //         } catch (_) {}
// //       }
// //       _setupControllerListener();
// //     }
// //
// //     // Sync like/count if parent changed them
// //     if (widget.isLiked != isLikedLocal) {
// //       isLikedLocal = widget.isLiked;
// //     }
// //     if (widget.reelsCount != currLikeCount) {
// //       currLikeCount = widget.reelsCount;
// //     }
// //   }
// //
// //   @override
// //   void dispose() {
// //     // remove listener but DO NOT dispose the controller (parent owns it)
// //     if (_controllerListener != null && widget.controller != null) {
// //       try {
// //         widget.controller!.removeListener(_controllerListener!);
// //       } catch (_) {}
// //     }
// //     isInitialised.dispose();
// //     updateDateDuration.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final appLocalizations = AppLocalizations.of(context)!;
// //     final theme = Theme.of(context);
// //     final style = theme.extension<TextStyleThemeExtension>()!;
// //     final List<String> report = [
// //       appLocalizations.irrelevant,
// //       appLocalizations.iJustDontLike,
// //       appLocalizations.unwantedContent,
// //       appLocalizations.scamFraudOrSpam,
// //     ];
// //
// //     return Stack(
// //       children: [
// //         // video area: show video if initialized, else empty (parent shows shimmer)
// //         ValueListenableBuilder<bool>(
// //           valueListenable: isInitialised,
// //           builder: (context, value, _) {
// //             if (value &&
// //                 widget.controller != null &&
// //                 widget.controller!.value.isInitialized) {
// //               return VideoPlayer(widget.controller!);
// //             } else {
// //               return const SizedBox.shrink(); // parent shows shimmer already
// //             }
// //           },
// //         ),
// //
// //         // overlay bottom
// //         Positioned(
// //           bottom: 20,
// //           left: 5,
// //           right: 5,
// //           child: Column(
// //             children: [
// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.end,
// //                 children: [
// //                   // Right-side action column
// //                   Container(
// //                     width: 80,
// //                     decoration: BoxDecoration(
// //                       boxShadow: [
// //                         BoxShadow(
// //                           blurRadius: 100,
// //                           spreadRadius: 1,
// //                           color: Colors.transparent.withOpacity(0.15),
// //                         ),
// //                       ],
// //                     ),
// //                     child: Column(
// //                       mainAxisSize: MainAxisSize.min,
// //                       children: [
// //                         GestureDetector(
// //                           onTap: !AuthService.isLoggedIn
// //                               ? () {
// //                                   showLoginPromptDialog(context);
// //                                 }
// //                               : () {
// //                                   // like/unlike interaction via new bloc so parent can be updated
// //                                   final bloc = ReelBloc(reelApi: ReelApiImpl());
// //                                   if (isLikedLocal) {
// //                                     bloc.add(InteractWithReelEvent(
// //                                         reelId: widget.reelContent.reels.id,
// //                                         isLiked: false));
// //                                     currLikeCount =
// //                                         (currLikeCount - 1).clamp(0, 1 << 62);
// //                                   } else {
// //                                     bloc.add(InteractWithReelEvent(
// //                                         reelId: widget.reelContent.reels.id,
// //                                         isLiked: true));
// //                                     currLikeCount++;
// //                                   }
// //
// //                                   isLikedLocal = !isLikedLocal;
// //
// //                                   // notify parent
// //                                   widget.onLike(widget.reelContent.reels.id,
// //                                       isLikedLocal, currLikeCount);
// //
// //                                   setState(() {
// //                                     // triggers icon/Lottie change
// //                                     isAnimationCompleted = false;
// //                                   });
// //
// //                                   // if there is an animation, we can set completion later
// //                                   Future.delayed(
// //                                       const Duration(milliseconds: 900), () {
// //                                     if (mounted) {
// //                                       setState(
// //                                           () => isAnimationCompleted = true);
// //                                     }
// //                                   });
// //                                 },
// //                           child: Column(
// //                             children: [
// //                               Stack(
// //                                 alignment: Alignment.center,
// //                                 children: [
// //                                   if (isLikedLocal && !isAnimationCompleted)
// //                                     SizedBox(
// //                                       height: 55,
// //                                       width: 55,
// //                                       child: Lottie.asset(
// //                                         GifPath.clipFavAnimation,
// //                                         repeat: false,
// //                                         onLoaded: (composition) {
// //                                           Future.delayed(composition.duration,
// //                                               () {
// //                                             if (mounted) {
// //                                               setState(() {
// //                                                 isAnimationCompleted = true;
// //                                               });
// //                                             }
// //                                           });
// //                                         },
// //                                       ),
// //                                     ),
// //                                   if (!isLikedLocal || isAnimationCompleted)
// //                                     Image.asset(
// //                                       isLikedLocal
// //                                           ? AssetsPath.clipLikeIcon
// //                                           : AssetsPath.clipUnLikeIcon,
// //                                     ),
// //                                 ],
// //                               ),
// //                               const SizedBox(height: 4),
// //                               Text(currLikeCount.toString(),
// //                                   style: const TextStyle(color: Colors.white)),
// //                             ],
// //                           ),
// //                         ),
// //                         20.hGap,
// //                         GestureDetector(
// //                           onTap: () async {
// //                             if (!_isSharing) {
// //                               _isSharing = true;
// //                               await Share.share(appLocalizations
// //                                   .otherReelShare(widget.reelContent.reels.id));
// //                               Future.delayed(const Duration(seconds: 1), () {
// //                                 _isSharing = false;
// //                               });
// //                             }
// //                           },
// //                           child: CustomSvgIcons(
// //                               height: 23.h,
// //                               icon: SvgIcons.shareIcon,
// //                               color: Colors.white),
// //                         ),
// //                         20.hGap,
// //                         if (!widget.isAdmin)
// //                           GestureDetector(
// //                             onTap: !AuthService.isLoggedIn
// //                                 ? () => showLoginPromptDialog(context)
// //                                 : () {
// //                                     // show more/actions bottom sheet (follow/report)
// //                                     _showMoreOptions(context, isInitialised,
// //                                         appLocalizations, style);
// //                                   },
// //                             child: SizedBox(
// //                               height: 23.h,
// //                               width: 23.w,
// //                               child: CustomSvgIcons(
// //                                 height: 23.h,
// //                                 icon: SvgIcons.horizontalThreeDots,
// //                                 color: Colors.white,
// //                               ),
// //                             ),
// //                           ),
// //                         20.hGap,
// //                       ],
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //
// //               // Bottom left: avatar, name, description and follow/book button
// //               Row(
// //                 crossAxisAlignment: CrossAxisAlignment.end,
// //                 children: [
// //                   Expanded(
// //                     child: Container(
// //                       width: 80,
// //                       decoration: BoxDecoration(
// //                         boxShadow: [
// //                           BoxShadow(
// //                             blurRadius: 100,
// //                             spreadRadius: 1,
// //                             color: Colors.transparent.withOpacity(0.15),
// //                           ),
// //                         ],
// //                       ),
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         mainAxisSize: MainAxisSize.min,
// //                         children: [
// //                           Row(
// //                             mainAxisAlignment: MainAxisAlignment.start,
// //                             children: [
// //                               GestureDetector(
// //                                 onTap: !AuthService.isLoggedIn
// //                                     ? () => showLoginPromptDialog(context)
// //                                     : () => context.push(
// //                                         Routes.otherProfileLandingScreen,
// //                                         extra:
// //                                             widget.reelContent.reels.createdBy),
// //                                 child: CircleAvatar(
// //                                   backgroundImage: widget.isAdmin
// //                                       ? const AssetImage(AssetsPath.daivLogo)
// //                                       : NetworkImage(widget.reelContent.reels
// //                                           .profilePicturePath) as ImageProvider,
// //                                   radius: 18,
// //                                 ),
// //                               ),
// //                               const SizedBox(width: 10),
// //                               Column(
// //                                 crossAxisAlignment: CrossAxisAlignment.start,
// //                                 children: [
// //                                   Text(
// //                                     widget.reelContent.reels.fullName,
// //                                     style: const TextStyle(
// //                                         color: Colors.white,
// //                                         fontWeight: FontWeight.bold),
// //                                   ),
// //                                   Row(
// //                                     children: [
// //                                       CustomSvgIcons(
// //                                           icon: SvgIcons.musicIcon,
// //                                           color: Colors.white,
// //                                           height: 15),
// //                                       8.wGap,
// //                                       SizedBox(
// //                                         width: 90.w,
// //                                         child: Text(
// //                                           "User Audio",
// //                                           maxLines: 1,
// //                                           overflow: TextOverflow.ellipsis,
// //                                           style: style.regularWhite14
// //                                               ?.copyWith(color: Colors.white),
// //                                         ),
// //                                       ),
// //                                     ],
// //                                   ),
// //                                 ],
// //                               ),
// //                               const SizedBox(height: 2),
// //                               // Follow / Book Now button
// //                               if (!widget.isAdmin)
// //                                 BlocListener<ReelBloc, ReelState>(
// //                                   listener: (context, state) {
// //                                     if (state is FollowState) {
// //                                       // notifies follow changes if needed
// //                                     }
// //                                   },
// //                                   child: GestureDetector(
// //                                     onTap: !AuthService.isLoggedIn
// //                                         ? () => showLoginPromptDialog(context)
// //                                         : () => _onFollowOrBook(context),
// //                                     child: Container(
// //                                       height: 30.h,
// //                                       width: 90.w,
// //                                       padding:
// //                                           EdgeInsets.symmetric(horizontal: 5.w),
// //                                       decoration: BoxDecoration(
// //                                         image: const DecorationImage(
// //                                             image: AssetImage(
// //                                                 AssetsPath.goldenButtonBG)),
// //                                         borderRadius: BorderRadius.circular(5),
// //                                         boxShadow: [
// //                                           BoxShadow(
// //                                               blurRadius: 100,
// //                                               spreadRadius: 1,
// //                                               color: Colors.transparent
// //                                                   .withOpacity(0.15)),
// //                                         ],
// //                                       ),
// //                                       alignment: Alignment.center,
// //                                       child: const Text("Book Now",
// //                                           style: TextStyle(
// //                                               color: Colors.black,
// //                                               fontSize: 10,
// //                                               fontWeight: FontWeight.w600)),
// //                                     ),
// //                                   ),
// //                                 )
// //                               else
// //                                 const SizedBox.shrink(),
// //                             ],
// //                           ),
// //                           const SizedBox(height: 10),
// //                           GestureDetector(
// //                             onTap: () {
// //                               // expand/collapse description
// //                               // keep a simple behavior here (you may want to move to stateful)
// //                             },
// //                             child: Text(widget.reelContent.reels.description,
// //                                 maxLines: 1,
// //                                 style: const TextStyle(color: Colors.white)),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //
// //               10.hGap,
// //               ValueListenableBuilder<double>(
// //                 valueListenable: updateDateDuration,
// //                 builder: (context, value, _) {
// //                   final controller = widget.controller;
// //
// //                   if (controller == null || !controller.value.isInitialized) {
// //                     return Container(
// //                       height: 4,
// //                       color: Colors.white38,
// //                     );
// //                   }
// //
// //                   final totalMs = controller.value.duration.inMilliseconds;
// //                   double progress = value.clamp(0.0, 1.0);
// //
// //                   return LayoutBuilder(builder: (context, constraints) {
// //                     final width = constraints.maxWidth;
// //
// //                     return RawGestureDetector(
// //                       gestures: {
// //                         _ForceHorizontalPanGestureRecognizer:
// //                             GestureRecognizerFactoryWithHandlers<
// //                                 _ForceHorizontalPanGestureRecognizer>(
// //                           () => _ForceHorizontalPanGestureRecognizer()
// //                             ..onDown = (details) {
// //                               isScrubbing = true;
// //
// //                               final dx =
// //                                   details.localPosition.dx.clamp(0, width);
// //                               final newProg = dx / width;
// //                               updateDateDuration.value = newProg;
// //
// //                               controller.seekTo(Duration(
// //                                   milliseconds: (totalMs * newProg).toInt()));
// //                             }
// //                             ..onUpdate = (details) {
// //                               isScrubbing = true;
// //
// //                               final dx =
// //                                   details.localPosition.dx.clamp(0, width);
// //                               final newProg = dx / width;
// //
// //                               updateDateDuration.value = newProg;
// //                             }
// //                             ..onEnd = (details) {
// //                               final newPosMs =
// //                                   (totalMs * updateDateDuration.value).toInt();
// //
// //                               controller
// //                                   .seekTo(Duration(milliseconds: newPosMs));
// //
// //                               // Allow controller listener again after 0.1 sec
// //                               Future.delayed(const Duration(milliseconds: 100),
// //                                   () {
// //                                 if (mounted) isScrubbing = false;
// //                               });
// //                             },
// //                           (instance) {},
// //                         ),
// //                       },
// //                       child: Container(
// //                         height: 32, // big touch area
// //                         alignment: Alignment.center,
// //                         child: Stack(
// //                           alignment: Alignment.centerLeft,
// //                           children: [
// //                             // background bar
// //                             Container(
// //                               height: 4,
// //                               width: double.infinity,
// //                               decoration: BoxDecoration(
// //                                 color: Colors.white.withOpacity(0.35),
// //                                 borderRadius: BorderRadius.circular(2),
// //                               ),
// //                             ),
// //
// //                             // progress bar
// //                             FractionallySizedBox(
// //                               widthFactor: progress,
// //                               child: Container(
// //                                 height: 4,
// //                                 decoration: BoxDecoration(
// //                                   color: Color(0xFFCD9738),
// //                                   borderRadius: BorderRadius.circular(2),
// //                                 ),
// //                               ),
// //                             ),
// //
// //                             // white indicator
// //                             Positioned(
// //                               left: (progress * width) - 1,
// //                               child: Container(
// //                                 width: 2,
// //                                 height: 7,
// //                                 color: Colors.white,
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     );
// //                   });
// //                 },
// //               ),
// //
// //               // ValueListenableBuilder<double>(
// //               //   valueListenable: updateDateDuration,
// //               //   builder: (context, value, _) {
// //               //     final controller = widget.controller;
// //               //
// //               //     if (controller == null || !controller.value.isInitialized) {
// //               //       return Container(
// //               //         height: 4,
// //               //         color: Colors.white.withOpacity(0.4),
// //               //       );
// //               //     }
// //               //
// //               //     final durationMs = controller.value.duration.inMilliseconds;
// //               //     final positionMs = controller.value.position.inMilliseconds;
// //               //
// //               //     double progress =
// //               //     durationMs == 0 ? 0 : (positionMs / durationMs).clamp(0.0, 1.0);
// //               //
// //               //     return LayoutBuilder(
// //               //       builder: (context, constraints) {
// //               //         final width = constraints.maxWidth;
// //               //
// //               //         return RawGestureDetector(
// //               //           gestures: {
// //               //             HorizontalDragGestureRecognizer:
// //               //             GestureRecognizerFactoryWithHandlers<
// //               //                 HorizontalDragGestureRecognizer>(
// //               //                   () => HorizontalDragGestureRecognizer()
// //               //                 ..onStart = (details) {}
// //               //                 ..onUpdate = (details) {
// //               //                   final dx = details.localPosition.dx.clamp(0, width);
// //               //                   final newProgress = dx / width;
// //               //
// //               //                   // FOR LIVE UI UPDATE
// //               //                   updateDateDuration.value = newProgress;
// //               //                 }
// //               //                 ..onEnd = (details) {
// //               //                   final newPos = Duration(
// //               //                     milliseconds:
// //               //                     (durationMs * updateDateDuration.value).toInt(),
// //               //                   );
// //               //                   controller.seekTo(newPos);
// //               //                 },
// //               //                   (instance) {},
// //               //             ),
// //               //             TapGestureRecognizer:
// //               //             GestureRecognizerFactoryWithHandlers<TapGestureRecognizer>(
// //               //                   () => TapGestureRecognizer()
// //               //                 ..onTapDown = (details) {
// //               //                   final dx = details.localPosition.dx.clamp(0, width);
// //               //                   final newProgress = dx / width;
// //               //
// //               //                   updateDateDuration.value = newProgress;
// //               //
// //               //                   controller.seekTo(
// //               //                     Duration(
// //               //                         milliseconds: (durationMs * newProgress).toInt()),
// //               //                   );
// //               //                 },
// //               //                   (instance) {},
// //               //             ),
// //               //           },
// //               //           child: Stack(
// //               //             alignment: Alignment.centerLeft,
// //               //             children: [
// //               //               // background line
// //               //               Container(
// //               //                 height: 4,
// //               //                 width: double.infinity,
// //               //                 decoration: BoxDecoration(
// //               //                   color: Colors.white.withOpacity(0.35),
// //               //                   borderRadius: BorderRadius.circular(2),
// //               //                 ),
// //               //               ),
// //               //
// //               //               // progress
// //               //               FractionallySizedBox(
// //               //                 widthFactor: updateDateDuration.value,
// //               //                 child: Container(
// //               //                   height: 4,
// //               //                   decoration: BoxDecoration(
// //               //                     color: const Color(0xFFCD9738),
// //               //                     borderRadius: BorderRadius.circular(2),
// //               //                   ),
// //               //                 ),
// //               //               ),
// //               //
// //               //               // white indicator line
// //               //               Positioned(
// //               //                 left: (updateDateDuration.value * width) - 0.5,
// //               //                 child: Container(
// //               //                   width: 2,
// //               //                   height: 6,
// //               //                   color: Colors.white,
// //               //                 ),
// //               //               ),
// //               //             ],
// //               //           ),
// //               //         );
// //               //       },
// //               //     );
// //               //   },
// //               // )
// //               // progress bar
// //               // Row(
// //               //   children: [
// //               //     Expanded(
// //               //       child: ValueListenableBuilder<double>(
// //               //         valueListenable: updateDateDuration,
// //               //         builder: (context, value, _) {
// //               //           final controller = widget.controller;
// //               //
// //               //           if (controller == null || !controller.value.isInitialized) {
// //               //             return Container(
// //               //               height: 4,
// //               //               color: Colors.white.withOpacity(0.4),
// //               //             );
// //               //           }
// //               //
// //               //           final durationMs = controller.value.duration.inMilliseconds;
// //               //           final positionMs = controller.value.position.inMilliseconds;
// //               //
// //               //           double progress =
// //               //           durationMs == 0 ? 0 : (positionMs / durationMs).clamp(0.0, 1.0);
// //               //
// //               //           return LayoutBuilder(
// //               //             builder: (context, constraints) {
// //               //               final width = constraints.maxWidth;
// //               //
// //               //               return RawGestureDetector(
// //               //                 gestures: {
// //               //                   HorizontalDragGestureRecognizer:
// //               //                   GestureRecognizerFactoryWithHandlers<
// //               //                       HorizontalDragGestureRecognizer>(
// //               //                         () => HorizontalDragGestureRecognizer()
// //               //                       ..onStart = (details) {}
// //               //                       ..onUpdate = (details) {
// //               //                         final dx = details.localPosition.dx.clamp(0, width);
// //               //                         final newProgress = dx / width;
// //               //
// //               //                         // FOR LIVE UI UPDATE
// //               //                         updateDateDuration.value = newProgress;
// //               //                       }
// //               //                       ..onEnd = (details) {
// //               //                         final newPos = Duration(
// //               //                           milliseconds:
// //               //                           (durationMs * updateDateDuration.value).toInt(),
// //               //                         );
// //               //                         controller.seekTo(newPos);
// //               //                       },
// //               //                         (instance) {},
// //               //                   ),
// //               //                   TapGestureRecognizer:
// //               //                   GestureRecognizerFactoryWithHandlers<TapGestureRecognizer>(
// //               //                         () => TapGestureRecognizer()
// //               //                       ..onTapDown = (details) {
// //               //                         final dx = details.localPosition.dx.clamp(0, width);
// //               //                         final newProgress = dx / width;
// //               //
// //               //                         updateDateDuration.value = newProgress;
// //               //
// //               //                         controller.seekTo(
// //               //                           Duration(
// //               //                               milliseconds: (durationMs * newProgress).toInt()),
// //               //                         );
// //               //                       },
// //               //                         (instance) {},
// //               //                   ),
// //               //                 },
// //               //                 child: Stack(
// //               //                   alignment: Alignment.centerLeft,
// //               //                   children: [
// //               //                     // background line
// //               //                     Container(
// //               //                       height: 4,
// //               //                       width: double.infinity,
// //               //                       decoration: BoxDecoration(
// //               //                         color: Colors.white.withOpacity(0.35),
// //               //                         borderRadius: BorderRadius.circular(2),
// //               //                       ),
// //               //                     ),
// //               //
// //               //                     // progress
// //               //                     FractionallySizedBox(
// //               //                       widthFactor: updateDateDuration.value,
// //               //                       child: Container(
// //               //                         height: 4,
// //               //                         decoration: BoxDecoration(
// //               //                           color: const Color(0xFFCD9738),
// //               //                           borderRadius: BorderRadius.circular(2),
// //               //                         ),
// //               //                       ),
// //               //                     ),
// //               //
// //               //                     // white indicator line
// //               //                     Positioned(
// //               //                       left: (updateDateDuration.value * width) - 0.5,
// //               //                       child: Container(
// //               //                         width: 2,
// //               //                         height: 6,
// //               //                         color: Colors.white,
// //               //                       ),
// //               //                     ),
// //               //                   ],
// //               //                 ),
// //               //               );
// //               //             },
// //               //           );
// //               //         },
// //               //       )
// //               //
// //               //
// //               //     )
// //               //
// //               //     //   ValueListenableBuilder<double>(
// //               //     //     valueListenable: updateDateDuration,
// //               //     //     builder: (context, value, _) {
// //               //     //       return LinearProgressIndicator(
// //               //     //         color: const Color(0xFFCD9738),
// //               //     //         value: value,
// //               //     //         backgroundColor: Colors.white,
// //               //     //       );
// //               //     //     },
// //               //     //   ),
// //               //     // ),
// //               //   ],
// //               // ),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// //
// //   void _onFollowOrBook(BuildContext context) {
// //     // maintain original behavior, e.g., navigate to puja details / follow popup
// //     final bloc = _bloc;
// //     // example: if admin then book, else follow flow (kept minimal here)
// //   }
// //
// //   void _showMoreOptions(BuildContext context, ValueNotifier<bool> isInitialised,
// //       AppLocalizations appLocalizations, TextStyleThemeExtension style) {
// //     // replicate your original bottom sheet/report/follow UI
// //     showModalBottomSheet(
// //       context: context,
// //       builder: (ctx) => CustomBottomSheetContent(
// //         outerPadding: EdgeInsets.zero,
// //         widget: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             Container(
// //                 width: 50,
// //                 height: 5,
// //                 decoration: BoxDecoration(
// //                     borderRadius: BorderRadius.circular(10),
// //                     color: Colors.grey)),
// //             30.hGap,
// //             GestureDetector(
// //               onTap: () {
// //                 // follow/unfollow action (call bloc)
// //                 Navigator.of(context).pop();
// //               },
// //               child: Text(appLocalizations.follow,
// //                   style: const TextStyle(
// //                       fontSize: 16, fontWeight: FontWeight.w700)),
// //             ),
// //             // report option and more...
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // class _ForceHorizontalPanGestureRecognizer extends PanGestureRecognizer {
// //   @override
// //   void rejectGesture(int pointer) {
// //     // Force accept horizontal gestures → prevents PageView interference
// //     acceptGesture(pointer);
// //   }
// //
// //   @override
// //   void handleEvent(PointerEvent event) {
// //     super.handleEvent(event);
// //   }
// //
// //   @override
// //   String get debugDescription => 'force-horizontal-pan';
// // }
//
// import 'dart:async';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:video_player/video_player.dart';
// import 'package:lottie/lottie.dart';
// import 'package:share_plus/share_plus.dart';
//
// class ReelsPlayer extends StatefulWidget {
//   const ReelsPlayer({
//     super.key,
//     required this.reelContent,
//     required this.controller, // controller is passed by parent (may be null if not ready)
//     required this.index,
//     required this.onLike,
//     required this.isLiked,
//     required this.reelsCount,
//     required this.isAdmin,
//   });
//
//   final VideoPlayerController? controller;
//   final Function(int id, bool isLike, int count) onLike;
//   final ReelContent reelContent;
//   final int index;
//   final int reelsCount;
//   final bool isLiked;
//   final bool isAdmin;
//
//   @override
//   State<ReelsPlayer> createState() => _ReelsPlayerState();
// }
//
// class _ReelsPlayerState extends State<ReelsPlayer> {
//   late ReelBloc _bloc;
//   bool _isSharing = false;
//   bool isLikedLocal = false;
//   int currLikeCount = 0;
//   bool isAnimationCompleted = true;
//
//   // driven from the parent's controller
//   final ValueNotifier<bool> isInitialised = ValueNotifier<bool>(false);
//   final ValueNotifier<double> updateDateDuration = ValueNotifier<double>(0.0);
//
//   VoidCallback? _controllerListener;
//   bool isScrubbing = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _bloc = ReelBloc(reelApi: ReelApiImpl());
//
//     // initialize local like state from parent props
//     isLikedLocal = widget.isLiked;
//     currLikeCount = widget.reelsCount;
//
//     _setupControllerListener();
//   }
//
//   void _setupControllerListener() {
//     // remove any previously attached listener on the old controller (if exists)
//     if (_controllerListener != null && widget.controller != null) {
//       try {
//         widget.controller!.removeListener(_controllerListener!);
//       } catch (_) {}
//     }
//
//     if (widget.controller != null) {
//       _controllerListener = () {
//         final c = widget.controller!;
//         if (!mounted) return;
//
//         // IMPORTANT: while scrubbing, do not overwrite the scrubbing value
//         if (isScrubbing) return;
//
//         if (c.value.isInitialized) {
//           isInitialised.value = true;
//
//           final durMs = c.value.duration.inMilliseconds;
//           final posMs = c.value.position.inMilliseconds;
//
//           if (durMs > 0) {
//             updateDateDuration.value = (posMs / durMs).clamp(0.0, 1.0);
//           }
//         } else {
//           isInitialised.value = false;
//         }
//       };
//
//       try {
//         widget.controller!.addListener(_controllerListener!);
//       } catch (e) {
//         debugPrint('Failed to add controller listener: $e');
//       }
//     } else {
//       // no controller yet
//       isInitialised.value = false;
//       updateDateDuration.value = 0.0;
//     }
//   }
//
//   @override
//   void didUpdateWidget(covariant ReelsPlayer oldWidget) {
//     super.didUpdateWidget(oldWidget);
//
//     // Reattach listener if controller instance changed
//     if (oldWidget.controller != widget.controller) {
//       if (oldWidget.controller != null && _controllerListener != null) {
//         try {
//           oldWidget.controller!.removeListener(_controllerListener!);
//         } catch (_) {}
//       }
//       _setupControllerListener();
//     }
//
//     // sync like/count if parent changed them
//     if (widget.isLiked != isLikedLocal) {
//       isLikedLocal = widget.isLiked;
//     }
//     if (widget.reelsCount != currLikeCount) {
//       currLikeCount = widget.reelsCount;
//     }
//   }
//
//   @override
//   void dispose() {
//     // remove listener but DO NOT dispose the controller (parent owns it)
//     if (_controllerListener != null && widget.controller != null) {
//       try {
//         widget.controller!.removeListener(_controllerListener!);
//       } catch (_) {}
//     }
//     isInitialised.dispose();
//     updateDateDuration.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final appLocalizations = AppLocalizations.of(context)!;
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     final reportOptions = [
//       appLocalizations.irrelevant,
//       appLocalizations.iJustDontLike,
//       appLocalizations.unwantedContent,
//       appLocalizations.scamFraudOrSpam,
//     ];
//
//     return Stack(
//       children: [
//         // Video area: parent shows shimmer if not ready; child shows video if controller initialized
//         ValueListenableBuilder<bool>(
//           valueListenable: isInitialised,
//           builder: (context, value, _) {
//             if (value &&
//                 widget.controller != null &&
//                 widget.controller!.value.isInitialized) {
//               return VideoPlayer(widget.controller!);
//             } else {
//               return const SizedBox.shrink();
//             }
//           },
//         ),
//
//         // Bottom overlays
//         Positioned(
//           bottom: 0,
//           left: 5,
//           right: 5,
//           child: Column(
//             children: [
//               // Right-side action column & top action row
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   Container(
//                     width: 80,
//                     decoration: BoxDecoration(
//                       boxShadow: [
//                         BoxShadow(
//                           blurRadius: 100,
//                           spreadRadius: 1,
//                           color: Colors.transparent.withOpacity(0.15),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         // LIKE
//                         GestureDetector(
//                           onTap: !AuthService.isLoggedIn
//                               ? () {
//                                   showLoginPromptDialog(context);
//                                 }
//                               : () {
//                                   final bloc = ReelBloc(reelApi: ReelApiImpl());
//                                   if (isLikedLocal) {
//                                     bloc.add(InteractWithReelEvent(
//                                         reelId: widget.reelContent.reels.id,
//                                         isLiked: false));
//                                     currLikeCount =
//                                         (currLikeCount - 1).clamp(0, 1 << 62);
//                                   } else {
//                                     bloc.add(InteractWithReelEvent(
//                                         reelId: widget.reelContent.reels.id,
//                                         isLiked: true));
//                                     currLikeCount++;
//                                   }
//
//                                   isLikedLocal = !isLikedLocal;
//
//                                   widget.onLike(widget.reelContent.reels.id,
//                                       isLikedLocal, currLikeCount);
//
//                                   setState(() {
//                                     isAnimationCompleted = false;
//                                   });
//
//                                   Future.delayed(
//                                       const Duration(milliseconds: 900), () {
//                                     if (mounted) {
//                                       setState(
//                                           () => isAnimationCompleted = true);
//                                     }
//                                   });
//                                 },
//                           child: Column(
//                             children: [
//                               Stack(
//                                 alignment: Alignment.center,
//                                 children: [
//                                   if (isLikedLocal && !isAnimationCompleted)
//                                     SizedBox(
//                                       height: 55,
//                                       width: 55,
//                                       child: Lottie.asset(
//                                         GifPath.clipFavAnimation,
//                                         repeat: false,
//                                         onLoaded: (composition) {
//                                           Future.delayed(composition.duration,
//                                               () {
//                                             if (mounted) {
//                                               setState(() {
//                                                 isAnimationCompleted = true;
//                                               });
//                                             }
//                                           });
//                                         },
//                                       ),
//                                     ),
//                                   if (!isLikedLocal || isAnimationCompleted)
//                                     Image.asset(
//                                       isLikedLocal
//                                           ? AssetsPath.clipLikeIcon
//                                           : AssetsPath.clipUnLikeIcon,
//                                     ),
//                                 ],
//                               ),
//                               const SizedBox(height: 4),
//                               Text(currLikeCount.toString(),
//                                   style: const TextStyle(color: Colors.white)),
//                             ],
//                           ),
//                         ),
//
//                         20.hGap,
//
//                         // SHARE
//                         GestureDetector(
//                           onTap: () async {
//                             if (!_isSharing) {
//                               _isSharing = true;
//                               await Share.share(appLocalizations
//                                   .otherReelShare(widget.reelContent.reels.id));
//                               Future.delayed(const Duration(seconds: 1), () {
//                                 _isSharing = false;
//                               });
//                             }
//                           },
//                           child: CustomSvgIcons(
//                               height: 23.h,
//                               icon: SvgIcons.shareIcon,
//                               color: Colors.white),
//                         ),
//
//                         20.hGap,
//
//                         // MORE (report/follow)
//                         if (!widget.isAdmin)
//                           GestureDetector(
//                             onTap: !AuthService.isLoggedIn
//                                 ? () => showLoginPromptDialog(context)
//                                 : () {
//                                     _showMoreOptions(
//                                         context, appLocalizations, style);
//                                   },
//                             child: SizedBox(
//                               height: 23.h,
//                               width: 23.w,
//                               child: CustomSvgIcons(
//                                 height: 23.h,
//                                 icon: SvgIcons.horizontalThreeDots,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ),
//
//                         20.hGap,
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//
//               // Left side: avatar, name, audio and follow/book button
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Expanded(
//                     child: Container(
//                       width: 80,
//                       decoration: BoxDecoration(
//                         boxShadow: [
//                           BoxShadow(
//                             blurRadius: 100,
//                             spreadRadius: 1,
//                             color: Colors.transparent.withOpacity(0.15),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             children: [
//                               GestureDetector(
//                                 onTap: !AuthService.isLoggedIn
//                                     ? () => showLoginPromptDialog(context)
//                                     : () => context.push(
//                                         Routes.otherProfileLandingScreen,
//                                         extra:
//                                             widget.reelContent.reels.createdBy),
//                                 child: CircleAvatar(
//                                   backgroundImage: widget.isAdmin
//                                       ? const AssetImage(AssetsPath.daivLogo)
//                                       : NetworkImage(widget.reelContent.reels
//                                           .profilePicturePath) as ImageProvider,
//                                   radius: 18,
//                                 ),
//                               ),
//                               const SizedBox(width: 10),
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     widget.reelContent.reels.fullName,
//                                     style: const TextStyle(
//                                         color: Colors.white,
//                                         fontWeight: FontWeight.bold),
//                                   ),
//                                   Row(
//                                     children: [
//                                       CustomSvgIcons(
//                                           icon: SvgIcons.musicIcon,
//                                           color: Colors.white,
//                                           height: 15),
//                                       8.wGap,
//                                       SizedBox(
//                                         width: 90.w,
//                                         child: Text(
//                                           "User Audio",
//                                           maxLines: 1,
//                                           overflow: TextOverflow.ellipsis,
//                                           style: style.regularWhite14
//                                               ?.copyWith(color: Colors.white),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 2),
//
//                               // Follow / Book Now
//                               if (widget.isAdmin)
//                                 BlocListener<ReelBloc, ReelState>(
//                                   listener: (context, state) {
//                                     if (state is FollowState) {
//                                       // handle UI change if required
//                                     }
//                                   },
//                                   child: GestureDetector(
//                                     onTap: !AuthService.isLoggedIn
//                                         ? () => showLoginPromptDialog(context)
//                                         : () => _onFollowOrBook(context),
//                                     child: Container(
//                                       height: 30.h,
//                                       width: 90.w,
//                                       padding:
//                                           EdgeInsets.symmetric(horizontal: 5.w),
//                                       decoration: BoxDecoration(
//                                         image: const DecorationImage(
//                                             image: AssetImage(
//                                                 AssetsPath.goldenButtonBG)),
//                                         borderRadius: BorderRadius.circular(5),
//                                         boxShadow: [
//                                           BoxShadow(
//                                               blurRadius: 100,
//                                               spreadRadius: 1,
//                                               color: Colors.transparent
//                                                   .withOpacity(0.15)),
//                                         ],
//                                       ),
//                                       alignment: Alignment.center,
//                                       child: const Text("Book Now",
//                                           style: TextStyle(
//                                               color: Colors.black,
//                                               fontSize: 10,
//                                               fontWeight: FontWeight.w600)),
//                                     ),
//                                   ),
//                                 )
//                               else
//                                 const SizedBox.shrink(),
//                             ],
//                           ),
//                           const SizedBox(height: 10),
//                           GestureDetector(
//                             onTap: () {
//                               // expand/collapse description if you have that state
//                             },
//                             child: Text(widget.reelContent.reels.description,
//                                 maxLines: 1,
//                                 style: const TextStyle(color: Colors.white)),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//
//               5.hGap,
//
//               // ============================
//               // INSTAGRAM-STYLE PROGRESS BAR
//               // ============================
//               ValueListenableBuilder<double>(
//                 valueListenable: updateDateDuration,
//                 builder: (context, value, _) {
//                   final controller = widget.controller;
//
//                   if (controller == null || !controller.value.isInitialized) {
//                     return Container(
//                       height: 4,
//                       color: Colors.white38,
//                     );
//                   }
//
//                   final totalMs = controller.value.duration.inMilliseconds;
//                   double progress = value.clamp(0.0, 1.0);
//
//                   return LayoutBuilder(builder: (context, constraints) {
//                     final width = constraints.maxWidth;
//
//                     return Container(
//                       height: 45,
//                       // color: Colors.transparent,
//                       child: Padding(
//                         padding: const EdgeInsets.only(top: 17),
//                         child: Stack(
//                           children: [
//                             // background bar
//                             Container(
//                               height: 4,
//                               width: double.infinity,
//                               decoration: BoxDecoration(
//                                 color: Colors.white.withOpacity(0.32),
//                                 borderRadius: BorderRadius.circular(3),
//                               ),
//                             ),
//
//                             // progress fill
//                             FractionallySizedBox(
//                               widthFactor: progress,
//                               child: Container(
//                                 height: 4,
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFFCD9738),
//                                   borderRadius: BorderRadius.circular(3),
//                                 ),
//                               ),
//                             ),
//
//                             // small white indicator
//                             Positioned(
//                               left: (progress * width) - 1,
//                               child: Container(
//                                 width: 2,
//                                 height: 4,
//                                 color: const Color(0xFFCD9738),
//                               ),
//                             ),
//
//                             // big invisible touch layer on top (handles tap + drag)
//                             Positioned.fill(
//                               child: GestureDetector(
//                                 behavior: HitTestBehavior.translucent,
//                                 onTapDown: (details) {
//                                   isScrubbing = true;
//
//                                   final dx =
//                                       details.localPosition.dx.clamp(0, width);
//                                   final newProg = dx / width;
//
//                                   updateDateDuration.value = newProg;
//
//                                   controller.seekTo(
//                                     Duration(
//                                         milliseconds:
//                                             (totalMs * newProg).toInt()),
//                                   );
//
//                                   Future.delayed(
//                                       const Duration(milliseconds: 80), () {
//                                     if (mounted) isScrubbing = false;
//                                   });
//                                 },
//                                 onHorizontalDragStart: (_) {
//                                   isScrubbing = true;
//                                 },
//                                 onHorizontalDragUpdate: (details) {
//                                   isScrubbing = true;
//
//                                   final dx =
//                                       details.localPosition.dx.clamp(0, width);
//                                   updateDateDuration.value = dx / width;
//                                 },
//                                 onHorizontalDragEnd: (_) {
//                                   controller.seekTo(
//                                     Duration(
//                                       milliseconds:
//                                           (totalMs * updateDateDuration.value)
//                                               .toInt(),
//                                     ),
//                                   );
//
//                                   Future.delayed(
//                                       const Duration(milliseconds: 120), () {
//                                     if (mounted) isScrubbing = false;
//                                   });
//                                 },
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   });
//                 },
//               ),
//
//               // end of bottom column
//             ],
//           ),
//         ),
//       ],
//     );
//   }
//
//   void _onFollowOrBook(BuildContext context) {
//     // keep the original behavior for follow/book
//     // If admin -> book flow, else follow flow (use your existing bloc actions)
//   }
//
//   void _showMoreOptions(BuildContext context, AppLocalizations appLocalizations,
//       TextStyleThemeExtension style) {
//     showModalBottomSheet(
//       context: context,
//       builder: (ctx) => CustomBottomSheetContent(
//         outerPadding: EdgeInsets.zero,
//         widget: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//                 width: 50,
//                 height: 5,
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10),
//                     color: Colors.grey)),
//             30.hGap,
//             GestureDetector(
//               onTap: () {
//                 Navigator.of(context).pop();
//                 // call follow/unfollow
//               },
//               child: Text(appLocalizations.follow,
//                   style: const TextStyle(
//                       fontSize: 16, fontWeight: FontWeight.w700)),
//             ),
//             // add other options (report...) here as you had earlier
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // you can keep this class if you used it elsewhere; not required by the final bar implementation
// class _ForceHorizontalPanGestureRecognizer extends PanGestureRecognizer {
//   @override
//   void rejectGesture(int pointer) {
//     // Force accept horizontal gestures → prevents PageView interference
//     acceptGesture(pointer);
//   }
//
//   @override
//   String get debugDescription => 'force-horizontal-pan';
// }

import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';

import 'dart:async';


import '../../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../../core/network/auth_service.dart';
import '../../../../../utils/common_widgets/custom_bottom_sheet.dart';
import '../../../../../utils/common_widgets/custom_button.dart';
import '../../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../../utils/common_widgets/login_prompt_dialog.dart';
import '../../../../../utils/constants/assets_path.dart';
import '../../../../../utils/constants/routes_name.dart';
import '../../../../home_screen/presentation/args/puja_details_args.dart';
import '../../../data/model/reels_model.dart';
import '../../../domain/repositories/reel_repository_impl.dart';
import '../../bloc/reel_bloc.dart';

class ReelsPlayer extends StatefulWidget {
  const ReelsPlayer({
    super.key,
    required this.reelContent,
    required this.controller, // controller is passed by parent (may be null if not ready)
    required this.index,
    required this.onLike,
    required this.isLiked,
    required this.reelsCount,
    required this.isAdmin,
  });

  final VideoPlayerController? controller;
  final Function(int id, bool isLike, int count) onLike;
  final ReelContent reelContent;
  final int index;
  final int reelsCount;
  final bool isLiked;
  final bool isAdmin;

  @override
  State<ReelsPlayer> createState() => _ReelsPlayerState();
}

class _ReelsPlayerState extends State<ReelsPlayer> {
  late ReelBloc _bloc;
  bool _isSharing = false;
  bool isLikedLocal = false;
  int currLikeCount = 0;
  bool isAnimationCompleted = true;

  // driven from the parent's controller
  final ValueNotifier<bool> isInitialised = ValueNotifier<bool>(false);
  final ValueNotifier<double> updateDateDuration = ValueNotifier<double>(0.0);
  final ValueNotifier<bool> isFollow = ValueNotifier(false);
  final ValueNotifier<String> selectedVal = ValueNotifier<String>('');

  VoidCallback? _controllerListener;
  bool isScrubbing = false;

  @override
  void initState() {
    super.initState();
    _bloc = ReelBloc(reelApi: ReelApiImpl());

    // initialize local like state from parent props
    isLikedLocal = widget.isLiked;
    currLikeCount = widget.reelsCount;
    isLiked = widget.isLiked;
    isFollow.value = widget.reelContent.reels.following;

    _setupControllerListener();
  }

  void _setupControllerListener() {
    // remove any previously attached listener on the old controller (if exists)
    if (_controllerListener != null && widget.controller != null) {
      try {
        widget.controller!.removeListener(_controllerListener!);
      } catch (_) {}
    }

    if (widget.controller != null) {
      _controllerListener = () {
        final c = widget.controller!;
        if (!mounted) return;

        // IMPORTANT: while scrubbing, do not overwrite the scrubbing value
        if (isScrubbing) return;

        if (c.value.isInitialized) {
          isInitialised.value = true;

          final durMs = c.value.duration.inMilliseconds;
          final posMs = c.value.position.inMilliseconds;

          if (durMs > 0) {
            updateDateDuration.value = (posMs / durMs).clamp(0.0, 1.0);
          }
        } else {
          isInitialised.value = false;
        }
      };

      try {
        widget.controller!.addListener(_controllerListener!);
      } catch (e) {
        debugPrint('Failed to add controller listener: $e');
      }
    } else {
      // no controller yet
      isInitialised.value = false;
      updateDateDuration.value = 0.0;
    }
  }

  bool isLiked = false;
  bool isExpanded = false;
  int? selectedIndex;

  @override
  void didUpdateWidget(covariant ReelsPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Reattach listener if controller instance changed
    if (oldWidget.controller != widget.controller) {
      if (oldWidget.controller != null && _controllerListener != null) {
        try {
          oldWidget.controller!.removeListener(_controllerListener!);
        } catch (_) {}
      }
      _setupControllerListener();
    }

    // sync like/count if parent changed them
    if (widget.isLiked != isLikedLocal) {
      isLikedLocal = widget.isLiked;
    }
    if (widget.reelsCount != currLikeCount) {
      currLikeCount = widget.reelsCount;
    }
  }

  @override
  void dispose() {
    // remove listener but DO NOT dispose the controller (parent owns it)
    if (_controllerListener != null && widget.controller != null) {
      try {
        widget.controller!.removeListener(_controllerListener!);
      } catch (_) {}
    }
    isInitialised.dispose();
    updateDateDuration.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    final List<String> report = [
      appLocalizations.irrelevant,
      appLocalizations.iJustDontLike,
      appLocalizations.unwantedContent,
      appLocalizations.scamFraudOrSpam,
    ];

    return BlocProvider(
      create: (context) => _bloc,
      child: Stack(
        children: [
          // Video area: parent shows shimmer if not ready; child shows video if controller initialized
          ValueListenableBuilder<bool>(
            valueListenable: isInitialised,
            builder: (context, value, _) {
              if (value &&
                  widget.controller != null &&
                  widget.controller!.value.isInitialized) {
                return VideoPlayer(widget.controller!);
              } else {
                return const SizedBox.shrink();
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
                            onTap:
                            !AuthService.isLoggedIn
                                ? () {
                              showLoginPromptDialog(context);
                            }
                                : () {
                              final bloc = ReelBloc(
                                reelApi: ReelApiImpl(),
                              );
                              if (isLiked) {
                                bloc.add(
                                  InteractWithReelEvent(
                                    reelId: widget.reelContent.reels.id,
                                    isLiked: false,
                                  ),
                                );
                                currLikeCount--;
                              } else {
                                bloc.add(
                                  InteractWithReelEvent(
                                    reelId: widget.reelContent.reels.id,
                                    isLiked: true,
                                  ),
                                );
                                currLikeCount++;
                              }

                              widget.onLike.call(
                                widget.reelContent.reels.id,
                                !widget.isLiked,
                                currLikeCount,
                              );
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
                                            Future.delayed(
                                              composition.duration,
                                                  () {
                                                if (mounted) {
                                                  setState(() {
                                                    isAnimationCompleted = true;
                                                  });
                                                }
                                              },
                                            );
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
                                    widget.reelContent.reels.id,
                                  ),
                                );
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
                              onTap:
                              !AuthService.isLoggedIn
                                  ? () {
                                showLoginPromptDialog(context);
                              }
                                  : () {
                                showModalBottomSheet(
                                  context: context,
                                  builder:
                                      (ctx) => CustomBottomSheetContent(
                                    outerPadding: EdgeInsets.zero,
                                    widget: Column(
                                      mainAxisAlignment:
                                      MainAxisAlignment.start,
                                      mainAxisSize:
                                      MainAxisSize.min,
                                      children: [
                                        Container(
                                          width: 50,
                                          height: 5,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(
                                              10,
                                            ),
                                            color: Colors.grey,
                                          ),
                                        ),
                                        30.hGap,
                                        GestureDetector(
                                          behavior:
                                          HitTestBehavior
                                              .opaque,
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
                                                      builder: (
                                                          context,
                                                          val,
                                                          _,
                                                          ) {
                                                        final appLocalization =
                                                        AppLocalizations.of(
                                                          context,
                                                        )!; // Initialize here

                                                        return GestureDetector(
                                                          onTap:
                                                              () => _follow(
                                                            true,
                                                            appLocalization,
                                                          ),
                                                          child: Text(
                                                            val
                                                                ? appLocalization.unFollow
                                                                : appLocalization.follow,
                                                            style: const TextStyle(
                                                              fontSize:
                                                              16,
                                                              fontWeight:
                                                              FontWeight.w700,
                                                              fontFamily:
                                                              'Cabinet Grotest',
                                                            ),
                                                          ),
                                                        );
                                                      },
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
                                              if (!widget.isAdmin)
                                                Row(
                                                  children: [
                                                    5.wGap,
                                                    GestureDetector(
                                                      onTap: () {
                                                        context
                                                            .pop();
                                                        showModalBottomSheet(
                                                          context:
                                                          context,
                                                          builder:
                                                              (
                                                              ctx,
                                                              ) => CustomBottomSheetContent(
                                                            height:
                                                            455.h,
                                                            outerPadding:
                                                            EdgeInsets.zero,
                                                            widget: Column(
                                                              mainAxisAlignment:
                                                              MainAxisAlignment.start,
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment.center,
                                                              mainAxisSize:
                                                              MainAxisSize.min,
                                                              children: [
                                                                Container(
                                                                  width:
                                                                  50,
                                                                  height:
                                                                  5,
                                                                  decoration: BoxDecoration(
                                                                    borderRadius: BorderRadius.circular(
                                                                      10,
                                                                    ),
                                                                    color:
                                                                    Colors.grey,
                                                                  ),
                                                                ),
                                                                30.hGap,
                                                                Text(
                                                                  appLocalizations.report,
                                                                  style:
                                                                  theme
                                                                      .extension<
                                                                      TextStyleThemeExtension
                                                                  >()!
                                                                      .bold16!,
                                                                ),
                                                                10.hGap,
                                                                Text(
                                                                  appLocalizations.whyAreYouReportingThisPost,
                                                                ),
                                                                10.hGap,
                                                                ValueListenableBuilder(
                                                                  valueListenable:
                                                                  selectedVal,
                                                                  builder: (
                                                                      context,
                                                                      val,
                                                                      _,
                                                                      ) {
                                                                    return SizedBox(
                                                                      height:
                                                                      200.h,
                                                                      child: ListView.builder(
                                                                        itemCount:
                                                                        report.length,
                                                                        itemBuilder: (
                                                                            context,
                                                                            index,
                                                                            ) {
                                                                          return GestureDetector(
                                                                            onTap: () {
                                                                              selectedVal.value = index.toString();
                                                                            },
                                                                            child: Container(
                                                                              margin: EdgeInsets.symmetric(
                                                                                vertical:
                                                                                8.h,
                                                                              ),
                                                                              child: Row(
                                                                                children: [
                                                                                  CustomSvgIcons(
                                                                                    icon:
                                                                                    val ==
                                                                                        index.toString()
                                                                                        ? SvgIcons.filledRadioButton
                                                                                        : SvgIcons.radioButton,
                                                                                  ),
                                                                                  10.wGap,
                                                                                  Text(
                                                                                    report[index],
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          );
                                                                        },
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                                15.hGap,
                                                                CommonElevatedButton(
                                                                  label:
                                                                  appLocalizations.submit,
                                                                  onPressed: () {
                                                                    if (selectedVal.value !=
                                                                        '') {
                                                                      context.pop();
                                                                      showCustomBottomSheet(
                                                                        context:
                                                                        context,
                                                                        message:
                                                                        appLocalizations.thanksForYourFeedback,
                                                                        description:
                                                                        '',
                                                                        icon:
                                                                        Icons.check_circle_outline,
                                                                        iconColor:
                                                                        Colors.green,
                                                                      );
                                                                    }
                                                                  },
                                                                ),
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
                                                          'Cabinet Grotest',
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                            ],
                                          ),
                                        ),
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
                                  onTap:
                                  !AuthService.isLoggedIn
                                      ? () {
                                    showLoginPromptDialog(context);
                                  }
                                      : () => context.push(
                                    Routes.otherProfileLandingScreen,
                                    extra:
                                    widget
                                        .reelContent
                                        .reels
                                        .createdBy,
                                  ),
                                  child: CircleAvatar(
                                    backgroundImage:
                                    widget.isAdmin
                                        ? const AssetImage(
                                      AssetsPath.daivLogo,
                                    )
                                        : NetworkImage(
                                      widget
                                          .reelContent
                                          .reels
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
                                            style: style.regularWhite14
                                                ?.copyWith(color: Colors.white),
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
                                          icon: Icons.check_circle_outline,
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
                                        onTap:
                                        !AuthService.isLoggedIn
                                            ? () {
                                          showLoginPromptDialog(
                                            context,
                                          );
                                        }
                                            : () =>
                                        widget.isAdmin
                                            ? () {}
                                            : _follow(
                                          false,
                                          appLocalizations,
                                        ),
                                        child: Container(
                                          height: 30.h,
                                          width: 90.w,
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 5.w,
                                          ),
                                          decoration: BoxDecoration(
                                            image:
                                            !val
                                                ? const DecorationImage(
                                              image: AssetImage(
                                                AssetsPath
                                                    .goldenButtonBG,
                                              ),
                                            )
                                                : null,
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
                                          child: Text(
                                            val
                                                ? appLocalizations.following
                                                : appLocalizations.follow,
                                            style: TextStyle(
                                              color:
                                              val
                                                  ? Colors.white
                                                  : Colors.black,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                )
                                    : GestureDetector(
                                  onTap:
                                  !AuthService.isLoggedIn
                                      ? () {
                                    showLoginPromptDialog(context);
                                  }
                                      : () {
                                    widget.controller?.pause();
                                    context
                                        .push(
                                      Routes
                                          .homePujaDetailsScreen,
                                      extra: PujaDetailsArgs(
                                        id:
                                        widget
                                            .reelContent
                                            .reels
                                            .pujaId ??
                                            0,
                                        title:
                                        widget
                                            .reelContent
                                            .reels
                                            .fullName ??
                                            "",
                                      ),
                                    )
                                        .then(
                                          (value) =>
                                          widget.controller
                                              ?.play(),
                                    );
                                  },
                                  child: Container(
                                    height: 30.h,
                                    width: 90.w,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 5.w,
                                    ),
                                    decoration: BoxDecoration(
                                      image: const DecorationImage(
                                        image: AssetImage(
                                          AssetsPath.goldenButtonBG,
                                        ),
                                      ),

                                      borderRadius: BorderRadius.circular(
                                        5,
                                      ),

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
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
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
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Bottom overlays
          // Positioned(
          //   bottom: 0,
          //   left: 5,
          //   right: 5,
          //   child: Column(
          //     children: [
          //       // Right-side action column & top action row
          //       Row(
          //         mainAxisAlignment: MainAxisAlignment.end,
          //         children: [
          //           Container(
          //             width: 80,
          //             decoration: BoxDecoration(
          //               boxShadow: [
          //                 BoxShadow(
          //                   blurRadius: 100,
          //                   spreadRadius: 1,
          //                   color: Colors.transparent.withOpacity(0.15),
          //                 ),
          //               ],
          //             ),
          //             child: Column(
          //               mainAxisSize: MainAxisSize.min,
          //               children: [
          //                 // LIKE
          //                 GestureDetector(
          //                   onTap:
          //                       !AuthService.isLoggedIn
          //                           ? () {
          //                             showLoginPromptDialog(context);
          //                           }
          //                           : () {
          //                             final bloc = ReelBloc(
          //                               reelApi: ReelApiImpl(),
          //                             );
          //                             if (isLikedLocal) {
          //                               bloc.add(
          //                                 InteractWithReelEvent(
          //                                   reelId: widget.reelContent.reels.id,
          //                                   isLiked: false,
          //                                 ),
          //                               );
          //                               currLikeCount = (currLikeCount - 1).clamp(
          //                                 0,
          //                                 1 << 62,
          //                               );
          //                             } else {
          //                               bloc.add(
          //                                 InteractWithReelEvent(
          //                                   reelId: widget.reelContent.reels.id,
          //                                   isLiked: true,
          //                                 ),
          //                               );
          //                               currLikeCount++;
          //                             }
          //
          //                             isLikedLocal = !isLikedLocal;
          //
          //                             widget.onLike(
          //                               widget.reelContent.reels.id,
          //                               isLikedLocal,
          //                               currLikeCount,
          //                             );
          //
          //                             setState(() {
          //                               isAnimationCompleted = false;
          //                             });
          //
          //                             Future.delayed(
          //                               const Duration(milliseconds: 900),
          //                               () {
          //                                 if (mounted) {
          //                                   setState(
          //                                     () => isAnimationCompleted = true,
          //                                   );
          //                                 }
          //                               },
          //                             );
          //                           },
          //                   child: Column(
          //                     children: [
          //                       Stack(
          //                         alignment: Alignment.center,
          //                         children: [
          //                           if (isLikedLocal && !isAnimationCompleted)
          //                             SizedBox(
          //                               height: 55,
          //                               width: 55,
          //                               child: Lottie.asset(
          //                                 GifPath.clipFavAnimation,
          //                                 repeat: false,
          //                                 onLoaded: (composition) {
          //                                   Future.delayed(
          //                                     composition.duration,
          //                                     () {
          //                                       if (mounted) {
          //                                         setState(() {
          //                                           isAnimationCompleted = true;
          //                                         });
          //                                       }
          //                                     },
          //                                   );
          //                                 },
          //                               ),
          //                             ),
          //                           if (!isLikedLocal || isAnimationCompleted)
          //                             Image.asset(
          //                               isLikedLocal
          //                                   ? AssetsPath.clipLikeIcon
          //                                   : AssetsPath.clipUnLikeIcon,
          //                             ),
          //                         ],
          //                       ),
          //                       const SizedBox(height: 4),
          //                       Text(
          //                         currLikeCount.toString(),
          //                         style: const TextStyle(color: Colors.white),
          //                       ),
          //                     ],
          //                   ),
          //                 ),
          //
          //                 20.hGap,
          //
          //                 // SHARE
          //                 GestureDetector(
          //                   onTap: () async {
          //                     if (!_isSharing) {
          //                       _isSharing = true;
          //                       await Share.share(
          //                         appLocalizations.otherReelShare(
          //                           widget.reelContent.reels.id,
          //                         ),
          //                       );
          //                       Future.delayed(const Duration(seconds: 1), () {
          //                         _isSharing = false;
          //                       });
          //                     }
          //                   },
          //                   child: CustomSvgIcons(
          //                     height: 23.h,
          //                     icon: SvgIcons.shareIcon,
          //                     color: Colors.white,
          //                   ),
          //                 ),
          //
          //                 20.hGap,
          //
          //                 // MORE (report/follow)
          //                 if (!widget.isAdmin)
          //                   GestureDetector(
          //                     onTap:
          //                         !AuthService.isLoggedIn
          //                             ? () {
          //                               showLoginPromptDialog(context);
          //                             }
          //                             : () {
          //                               showModalBottomSheet(
          //                                 context: context,
          //                                 builder:
          //                                     (ctx) => CustomBottomSheetContent(
          //                                       outerPadding: EdgeInsets.zero,
          //                                       widget: Column(
          //                                         mainAxisAlignment:
          //                                             MainAxisAlignment.start,
          //                                         mainAxisSize: MainAxisSize.min,
          //                                         children: [
          //                                           Container(
          //                                             width: 50,
          //                                             height: 5,
          //                                             decoration: BoxDecoration(
          //                                               borderRadius:
          //                                                   BorderRadius.circular(
          //                                                     10,
          //                                                   ),
          //                                               color: Colors.grey,
          //                                             ),
          //                                           ),
          //                                           30.hGap,
          //                                           GestureDetector(
          //                                             behavior:
          //                                                 HitTestBehavior.opaque,
          //                                             child: Column(
          //                                               crossAxisAlignment:
          //                                                   CrossAxisAlignment
          //                                                       .start,
          //                                               children: [
          //                                                 if (!widget.isAdmin)
          //                                                   Row(
          //                                                     children: [
          //                                                       5.wGap,
          //                                                       ValueListenableBuilder(
          //                                                         valueListenable:
          //                                                             isFollow,
          //                                                         builder: (
          //                                                           context,
          //                                                           val,
          //                                                           _,
          //                                                         ) {
          //                                                           final appLocalization =
          //                                                               AppLocalizations.of(
          //                                                                 context,
          //                                                               )!; // Initialize here
          //
          //                                                           return GestureDetector(
          //                                                             onTap:
          //                                                                 () => _follow(
          //                                                                   true,
          //                                                                   appLocalization,
          //                                                                 ),
          //                                                             child: Text(
          //                                                               val
          //                                                                   ? appLocalization
          //                                                                       .unFollow
          //                                                                   : appLocalization
          //                                                                       .follow,
          //                                                               style: const TextStyle(
          //                                                                 fontSize:
          //                                                                     16,
          //                                                                 fontWeight:
          //                                                                     FontWeight.w700,
          //                                                                 fontFamily:
          //                                                                     'Cabinet Grotest',
          //                                                               ),
          //                                                             ),
          //                                                           );
          //                                                         },
          //                                                       ),
          //                                                     ],
          //                                                   ),
          //
          //                                                 16.hGap,
          //                                                 // GestureDetector(
          //                                                 //   onTap: () {
          //                                                 //     context.pop();
          //                                                 //     showCustomBottomSheet(
          //                                                 //       context: context,
          //                                                 //       message:
          //                                                 //           'Thanks For Your Feedback',
          //                                                 //       description: '',
          //                                                 //       icon:
          //                                                 //           Icons.check_circle_outline,
          //                                                 //       iconColor: Colors.green,
          //                                                 //     );
          //                                                 //   },
          //                                                 //   child: Row(
          //                                                 //     children: [
          //                                                 //       5.wGap,
          //                                                 //       const Text(
          //                                                 //         'Not interested',
          //                                                 //         style: TextStyle(
          //                                                 //             fontSize: 16,
          //                                                 //             fontWeight:
          //                                                 //                 FontWeight.w700,
          //                                                 //             fontFamily:
          //                                                 //                 'Cabinet Grotest'),
          //                                                 //       ),
          //                                                 //     ],
          //                                                 //   ),
          //                                                 // ),
          //                                                 // 16.hGap,
          //                                                 if (!widget.isAdmin)
          //                                                   Row(
          //                                                     children: [
          //                                                       5.wGap,
          //                                                       GestureDetector(
          //                                                         onTap: () {
          //                                                           context.pop();
          //                                                           showModalBottomSheet(
          //                                                             context:
          //                                                                 context,
          //                                                             builder:
          //                                                                 (
          //                                                                   ctx,
          //                                                                 ) => CustomBottomSheetContent(
          //                                                                   height:
          //                                                                       455.h,
          //                                                                   outerPadding:
          //                                                                       EdgeInsets.zero,
          //                                                                   widget: Column(
          //                                                                     mainAxisAlignment:
          //                                                                         MainAxisAlignment.start,
          //                                                                     crossAxisAlignment:
          //                                                                         CrossAxisAlignment.center,
          //                                                                     mainAxisSize:
          //                                                                         MainAxisSize.min,
          //                                                                     children: [
          //                                                                       Container(
          //                                                                         width:
          //                                                                             50,
          //                                                                         height:
          //                                                                             5,
          //                                                                         decoration: BoxDecoration(
          //                                                                           borderRadius: BorderRadius.circular(
          //                                                                             10,
          //                                                                           ),
          //                                                                           color:
          //                                                                               Colors.grey,
          //                                                                         ),
          //                                                                       ),
          //                                                                       30.hGap,
          //                                                                       Text(
          //                                                                         appLocalizations.report,
          //                                                                         style:
          //                                                                             theme
          //                                                                                 .extension<
          //                                                                                   TextStyleThemeExtension
          //                                                                                 >()!
          //                                                                                 .bold16!,
          //                                                                       ),
          //                                                                       10.hGap,
          //                                                                       Text(
          //                                                                         appLocalizations.whyAreYouReportingThisPost,
          //                                                                       ),
          //                                                                       10.hGap,
          //                                                                       ValueListenableBuilder(
          //                                                                         valueListenable:
          //                                                                             selectedVal,
          //                                                                         builder: (
          //                                                                           context,
          //                                                                           val,
          //                                                                           _,
          //                                                                         ) {
          //                                                                           return SizedBox(
          //                                                                             height:
          //                                                                                 200.h,
          //                                                                             child: ListView.builder(
          //                                                                               itemCount:
          //                                                                                   report.length,
          //                                                                               itemBuilder: (
          //                                                                                 context,
          //                                                                                 index,
          //                                                                               ) {
          //                                                                                 return GestureDetector(
          //                                                                                   onTap: () {
          //                                                                                     selectedVal.value = index.toString();
          //                                                                                   },
          //                                                                                   child: Container(
          //                                                                                     margin: EdgeInsets.symmetric(
          //                                                                                       vertical:
          //                                                                                           8.h,
          //                                                                                     ),
          //                                                                                     child: Row(
          //                                                                                       children: [
          //                                                                                         CustomSvgIcons(
          //                                                                                           icon:
          //                                                                                               val ==
          //                                                                                                       index.toString()
          //                                                                                                   ? SvgIcons.filledRadioButton
          //                                                                                                   : SvgIcons.radioButton,
          //                                                                                         ),
          //                                                                                         10.wGap,
          //                                                                                         Text(
          //                                                                                           report[index],
          //                                                                                         ),
          //                                                                                       ],
          //                                                                                     ),
          //                                                                                   ),
          //                                                                                 );
          //                                                                               },
          //                                                                             ),
          //                                                                           );
          //                                                                         },
          //                                                                       ),
          //                                                                       15.hGap,
          //                                                                       CommonElevatedButton(
          //                                                                         label:
          //                                                                             appLocalizations.submit,
          //                                                                         onPressed: () {
          //                                                                           if (selectedVal.value !=
          //                                                                               '') {
          //                                                                             context.pop();
          //                                                                             showCustomBottomSheet(
          //                                                                               context:
          //                                                                                   context,
          //                                                                               message:
          //                                                                                   appLocalizations.thanksForYourFeedback,
          //                                                                               description:
          //                                                                                   '',
          //                                                                               icon:
          //                                                                                   Icons.check_circle_outline,
          //                                                                               iconColor:
          //                                                                                   Colors.green,
          //                                                                             );
          //                                                                           }
          //                                                                         },
          //                                                                       ),
          //                                                                     ],
          //                                                                   ),
          //                                                                 ),
          //                                                           );
          //                                                         },
          //                                                         child: Text(
          //                                                           appLocalizations
          //                                                               .report,
          //                                                           style: const TextStyle(
          //                                                             fontSize:
          //                                                                 16,
          //                                                             fontWeight:
          //                                                                 FontWeight
          //                                                                     .w700,
          //                                                             fontFamily:
          //                                                                 'Cabinet Grotest',
          //                                                           ),
          //                                                         ),
          //                                                       ),
          //                                                     ],
          //                                                   ),
          //                                               ],
          //                                             ),
          //                                           ),
          //                                         ],
          //                                       ),
          //                                     ),
          //                               );
          //                             },
          //                     child: SizedBox(
          //                       height: 23.h,
          //                       width: 23.w,
          //                       child: CustomSvgIcons(
          //                         height: 23.h,
          //                         icon: SvgIcons.horizontalThreeDots,
          //                         color: Colors.white,
          //                       ),
          //                     ),
          //                   ),
          //
          //                 20.hGap,
          //               ],
          //             ),
          //           ),
          //         ],
          //       ),
          //
          //       // Left side: avatar, name, audio and follow/book button
          //       Row(
          //         crossAxisAlignment: CrossAxisAlignment.end,
          //         children: [
          //           Expanded(
          //             child: Container(
          //               width: 80,
          //               decoration: BoxDecoration(
          //                 boxShadow: [
          //                   BoxShadow(
          //                     blurRadius: 100,
          //                     spreadRadius: 1,
          //                     color: Colors.transparent.withOpacity(0.15),
          //                   ),
          //                 ],
          //               ),
          //               child: Column(
          //                 crossAxisAlignment: CrossAxisAlignment.start,
          //                 mainAxisSize: MainAxisSize.min,
          //                 children: [
          //                   Row(
          //                     mainAxisAlignment: MainAxisAlignment.start,
          //                     children: [
          //                       GestureDetector(
          //                         onTap:
          //                             !AuthService.isLoggedIn
          //                                 ? () => showLoginPromptDialog(context)
          //                                 : () => context.push(
          //                                   Routes.otherProfileLandingScreen,
          //                                   extra:
          //                                       widget
          //                                           .reelContent
          //                                           .reels
          //                                           .createdBy,
          //                                 ),
          //                         child: CircleAvatar(
          //                           backgroundImage:
          //                               widget.isAdmin
          //                                   ? const AssetImage(
          //                                     AssetsPath.daivLogo,
          //                                   )
          //                                   : NetworkImage(
          //                                         widget
          //                                             .reelContent
          //                                             .reels
          //                                             .profilePicturePath,
          //                                       )
          //                                       as ImageProvider,
          //                           radius: 18,
          //                         ),
          //                       ),
          //                       const SizedBox(width: 10),
          //                       Column(
          //                         crossAxisAlignment: CrossAxisAlignment.start,
          //                         children: [
          //                           Text(
          //                             widget.reelContent.reels.fullName,
          //                             style: const TextStyle(
          //                               color: Colors.white,
          //                               fontWeight: FontWeight.bold,
          //                             ),
          //                           ),
          //                           Row(
          //                             children: [
          //                               CustomSvgIcons(
          //                                 icon: SvgIcons.musicIcon,
          //                                 color: Colors.white,
          //                                 height: 15,
          //                               ),
          //                               8.wGap,
          //                               SizedBox(
          //                                 width: 90.w,
          //                                 child: Text(
          //                                   "User Audio",
          //                                   maxLines: 1,
          //                                   overflow: TextOverflow.ellipsis,
          //                                   style: style.regularWhite14?.copyWith(
          //                                     color: Colors.white,
          //                                   ),
          //                                 ),
          //                               ),
          //                             ],
          //                           ),
          //                         ],
          //                       ),
          //                       const SizedBox(height: 2),
          //
          //                       // Follow / Book Now
          //                       // if (widget.isAdmin)
          //                       //   BlocListener<ReelBloc, ReelState>(
          //                       //     listener: (context, state) {
          //                       //       if (state is FollowState) {
          //                       //         // handle UI change if required
          //                       //       }
          //                       //     },
          //                       //     child: GestureDetector(
          //                       //       onTap:
          //                       //           !AuthService.isLoggedIn
          //                       //               ? () =>
          //                       //                   showLoginPromptDialog(context)
          //                       //               : () => _onFollowOrBook(context),
          //                       //       child: Container(
          //                       //         height: 30.h,
          //                       //         width: 90.w,
          //                       //         padding: EdgeInsets.symmetric(
          //                       //           horizontal: 5.w,
          //                       //         ),
          //                       //         decoration: BoxDecoration(
          //                       //           image: const DecorationImage(
          //                       //             image: AssetImage(
          //                       //               AssetsPath.goldenButtonBG,
          //                       //             ),
          //                       //           ),
          //                       //           borderRadius: BorderRadius.circular(5),
          //                       //           boxShadow: [
          //                       //             BoxShadow(
          //                       //               blurRadius: 100,
          //                       //               spreadRadius: 1,
          //                       //               color: Colors.transparent
          //                       //                   .withOpacity(0.15),
          //                       //             ),
          //                       //           ],
          //                       //         ),
          //                       //         alignment: Alignment.center,
          //                       //         child: const Text(
          //                       //           "Book Now",
          //                       //           style: TextStyle(
          //                       //             color: Colors.black,
          //                       //             fontSize: 10,
          //                       //             fontWeight: FontWeight.w600,
          //                       //           ),
          //                       //         ),
          //                       //       ),
          //                       //     ),
          //                       //   )
          //                       // else
          //                       //   const SizedBox.shrink(),
          //                     ],
          //                   ),
          //                   const SizedBox(height: 10),
          //                   GestureDetector(
          //                     onTap: () {
          //                       // expand/collapse description if you have that state
          //                     },
          //                     child: Text(
          //                       widget.reelContent.reels.description,
          //                       maxLines: 1,
          //                       style: const TextStyle(color: Colors.white),
          //                     ),
          //                   ),
          //                 ],
          //               ),
          //             ),
          //           ),
          //         ],
          //       ),
          //
          //       5.hGap,
          //
          //       // ============================
          //       // INSTAGRAM-STYLE PROGRESS BAR
          //       // ============================
          //       ValueListenableBuilder<double>(
          //         valueListenable: updateDateDuration,
          //         builder: (context, value, _) {
          //           final controller = widget.controller;
          //
          //           if (controller == null || !controller.value.isInitialized) {
          //             return Container(height: 4, color: Colors.white38);
          //           }
          //
          //           final totalMs = controller.value.duration.inMilliseconds;
          //           double progress = value.clamp(0.0, 1.0);
          //
          //           return LayoutBuilder(
          //             builder: (context, constraints) {
          //               final width = constraints.maxWidth;
          //
          //               return Container(
          //                 height: 45,
          //                 // color: Colors.transparent,
          //                 child: Padding(
          //                   padding: const EdgeInsets.only(top: 17),
          //                   child: Stack(
          //                     children: [
          //                       // background bar
          //                       Container(
          //                         height: 4,
          //                         width: double.infinity,
          //                         decoration: BoxDecoration(
          //                           color: Colors.white.withOpacity(0.32),
          //                           borderRadius: BorderRadius.circular(3),
          //                         ),
          //                       ),
          //
          //                       // progress fill
          //                       FractionallySizedBox(
          //                         widthFactor: progress,
          //                         child: Container(
          //                           height: 4,
          //                           decoration: BoxDecoration(
          //                             color: const Color(0xFFCD9738),
          //                             borderRadius: BorderRadius.circular(3),
          //                           ),
          //                         ),
          //                       ),
          //
          //                       // small white indicator
          //                       Positioned(
          //                         left: (progress * width) - 1,
          //                         child: Container(
          //                           width: 2,
          //                           height: 4,
          //                           color: const Color(0xFFCD9738),
          //                         ),
          //                       ),
          //
          //                       // big invisible touch layer on top (handles tap + drag)
          //                       Positioned.fill(
          //                         child: GestureDetector(
          //                           behavior: HitTestBehavior.translucent,
          //                           onTapDown: (details) {
          //                             isScrubbing = true;
          //
          //                             final dx = details.localPosition.dx.clamp(
          //                               0,
          //                               width,
          //                             );
          //                             final newProg = dx / width;
          //
          //                             updateDateDuration.value = newProg;
          //
          //                             controller.seekTo(
          //                               Duration(
          //                                 milliseconds:
          //                                     (totalMs * newProg).toInt(),
          //                               ),
          //                             );
          //
          //                             Future.delayed(
          //                               const Duration(milliseconds: 80),
          //                               () {
          //                                 if (mounted) isScrubbing = false;
          //                               },
          //                             );
          //                           },
          //                           onHorizontalDragStart: (_) {
          //                             isScrubbing = true;
          //                           },
          //                           onHorizontalDragUpdate: (details) {
          //                             isScrubbing = true;
          //
          //                             final dx = details.localPosition.dx.clamp(
          //                               0,
          //                               width,
          //                             );
          //                             updateDateDuration.value = dx / width;
          //                           },
          //                           onHorizontalDragEnd: (_) {
          //                             controller.seekTo(
          //                               Duration(
          //                                 milliseconds:
          //                                     (totalMs * updateDateDuration.value)
          //                                         .toInt(),
          //                               ),
          //                             );
          //
          //                             Future.delayed(
          //                               const Duration(milliseconds: 120),
          //                               () {
          //                                 if (mounted) isScrubbing = false;
          //                               },
          //                             );
          //                           },
          //                         ),
          //                       ),
          //                     ],
          //                   ),
          //                 ),
          //               );
          //             },
          //           );
          //         },
          //       ),
          //
          //       // end of bottom column
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }

  _follow(bool isPop, AppLocalizations appLocalizations) {
    if (isFollow.value) {
      showModalBottomSheet(
        context: context,
        builder: (ctx) {
          final style = Theme.of(context).extension<TextStyleThemeExtension>()!;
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
                          _bloc.add(
                            FollowUnFollow(
                              id: widget.reelContent.reels.createdBy,
                              isPopUp: isPop,
                            ),
                          );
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
        },
      );
    } else {
      _bloc.add(
        FollowUnFollow(id: widget.reelContent.reels.createdBy, isPopUp: isPop),
      );
    }
  }

  void _showMoreOptions(
      BuildContext context,
      AppLocalizations appLocalizations,
      TextStyleThemeExtension style,
      ) {
    showModalBottomSheet(
      context: context,
      builder:
          (ctx) => CustomBottomSheetContent(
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
            30.hGap,
            GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
                // call follow/unfollow
              },
              child: Text(
                appLocalizations.follow,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            // add other options (report...) here as you had earlier
          ],
        ),
      ),
    );
  }
}

// you can keep this class if you used it elsewhere; not required by the final bar implementation
class _ForceHorizontalPanGestureRecognizer extends PanGestureRecognizer {
  @override
  void rejectGesture(int pointer) {
    // Force accept horizontal gestures → prevents PageView interference
    acceptGesture(pointer);
  }

  @override
  String get debugDescription => 'force-horizontal-pan';
}

void showCustomBottomSheet({
  required BuildContext context,
  required String message,
  required String description,
  required IconData icon,
  required Color iconColor,
}) {
  Future.delayed(const Duration(seconds: 1)).then((_) {
    if (Navigator.canPop(context)) Navigator.pop(context);
  });

  showModalBottomSheet(
    context: context,
    isDismissible: false,
    backgroundColor: Colors.transparent,
    builder:
        (_) => CustomBottomSheetContent(
      height: 90,
      outerPadding: EdgeInsets.zero,
      widget: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor),
          const SizedBox(width: 8),
          Text(message),
        ],
      ),
    ),
  );
}
