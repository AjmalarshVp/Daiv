// import 'dart:async'; // Add this
//
// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/core/network/auth_service.dart';
// import 'package:daiv/module/reels/data/model/reels_model.dart';
// import 'package:daiv/module/reels/domain/repositories/reel_repository_impl.dart';
// import 'package:daiv/module/reels/presentation/bloc/reel_bloc.dart';
// import 'package:daiv/module/reels/presentation/screens/widgets/reels_player.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
// import 'package:daiv/utils/constants/routes_name.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
// import 'package:video_player/video_player.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'arguments/add_reel_screen_args.dart';
//
// class ReelsLandingPage extends StatefulWidget {
//   const ReelsLandingPage({super.key});
//
//   @override
//   State<ReelsLandingPage> createState() => _ReelsLandingPageState();
// }
//
// class _ReelsLandingPageState extends State<ReelsLandingPage> {
//   final ReelBloc reelBloc = ReelBloc(reelApi: ReelApiImpl())..add(GetReels());
//   late VideoPlayerController playerController;
//   bool isLoading = false;
//   ReelsModel? response;
//   List<FavData> favData = [];
//
//   bool isMuted = false; // for mute state
//   bool showMuteIcon = false; // for showing icon
//   Timer? _iconTimer; // timer to hide icon
//
//   void _toggleMute() {
//     if (playerController.value.volume == 0) {
//       playerController.setVolume(1);
//       setState(() {
//         isMuted = false;
//         showMuteIcon = true;
//       });
//     } else {
//       playerController.setVolume(0);
//       setState(() {
//         isMuted = true;
//         showMuteIcon = true;
//       });
//     }
//
//     // Cancel any existing timer
//     _iconTimer?.cancel();
//     // Start a new timer to hide icon after 1 second
//     _iconTimer = Timer(const Duration(seconds: 1), () {
//       setState(() {
//         showMuteIcon = false;
//       });
//     });
//   }
//
//   @override
//   void dispose() {
//     _iconTimer?.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     final appLocalization = AppLocalizations.of(context)!;
//     return BlocProvider(
//       create: (context) => reelBloc,
//       child: CustomScaffold(
//         backgroundColor: Colors.black,
//         extendBody: false,
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           title: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               10.wGap,
//               Text(
//                 appLocalization.clips,
//                 style: style.bold16?.copyWith(
//                   color: Colors.white,
//                 ),
//               ),
//               const Spacer(),
//               BlocBuilder<ReelBloc, ReelState>(
//                 builder: (context, state) {
//                   return Visibility(
//                     visible: response != null && response!.content.isNotEmpty,
//                     child: GestureDetector(
//                       onTap: !AuthService.isLoggedIn
//                           ? () {
//                               showLoginPromptDialog(context);
//                             }
//                           : () {
//                               if (playerController.value.isPlaying) {
//                                 playerController.pause();
//                               }
//                               context.push(
//                                 Routes.addReelScreen,
//                                 extra: AddReelScreenArgs(reelBlocCtx: context),
//                               );
//                             },
//                       child: const Icon(
//                         Icons.camera_alt_outlined,
//                         color: Colors.white,
//                         size: 25,
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//         body: BlocConsumer<ReelBloc, ReelState>(
//           listener: (context, state) {
//             if (state is ReelsLoadingState) {
//               isLoading = true;
//             }
//             if (state is Reels) {
//               response = state.data;
//               isLoading = false;
//
//               // Creating a list of FavData objects
//
//               for (int idx = 0; idx < response!.content.length; idx++) {
//                 final reel = response!.content[idx];
//                 final likeCount = reel.reels.likeCount;
//                 final isLiked = reel.userReelInteraction.liked;
//
//                 // Ensure the list has enough entries
//                 while (favData.length <= idx) {
//                   favData.add(FavData(
//                       isLiked: false, reelsCount: 0)); // Add a default entry
//                 }
//
//                 // Update the favData list with new FavData at the current index
//                 favData[idx] = FavData(isLiked: isLiked, reelsCount: likeCount);
//               }
//             }
//           },
//           builder: (context, state) {
//             if (isLoading) {
//               return Container(
//                 color: Colors.black,
//                 width: MediaQuery.sizeOf(context).width,
//                 height: MediaQuery.sizeOf(context).height,
//                 alignment: Alignment.center,
//                 child: const Center(
//                   child: CircularProgressIndicator(),
//                 ),
//               );
//             }
//             if (!isLoading &&
//                 response != null &&
//                 response!.content.isNotEmpty) {
//               return PageView.builder(
//                   itemCount: response?.content.length ?? 0,
//                   scrollDirection: Axis.vertical,
//                   itemBuilder: (ctx, idx) {
//                     return GestureDetector(
//                       onTap: _toggleMute,
//                       child: Stack(
//                         alignment: Alignment.center,
//                         children: [
//                           ReelsPlayer(
//                             index: idx,
//                             reelContent: response!.content[idx],
//                             player: (VideoPlayerController controller) {
//                               playerController = controller;
//                               playerController.setVolume(isMuted ? 0 : 1);
//                             },
//                             onLike: (int id, bool isLiked, int count) {
//                               context.read<ReelBloc>().add(
//                                     InteractWithReelEvent(
//                                       reelId: id,
//                                       isLiked: !response!.content[idx]
//                                           .userReelInteraction.liked,
//                                     ),
//                                   );
//                               if (isLiked) {
//                                 favData[idx] =
//                                     FavData(isLiked: true, reelsCount: count);
//                               } else {
//                                 favData[idx] =
//                                     FavData(isLiked: false, reelsCount: count);
//                               }
//                             },
//                             favData: [],
//                             isLiked: favData[idx].isLiked,
//                             reelsCount: favData[idx].reelsCount,
//                           ),
//                           // Mute/unmute icon in center
//                           if (showMuteIcon)
//                             Container(
//                               decoration: BoxDecoration(
//                                 color: Colors.black.withOpacity(0.5),
//                                 shape: BoxShape.circle,
//                               ),
//                               padding: const EdgeInsets.all(12),
//                               child: Icon(
//                                 isMuted ? Icons.volume_off : Icons.volume_up,
//                                 color: Colors.white,
//                                 size: 40,
//                               ),
//                             ),
//                         ],
//                       ),
//                     );
//                   });
//             }
//             if (!isLoading && response != null && response!.content.isEmpty) {
//               return Container(
//                 color: Colors.black,
//                 width: MediaQuery.sizeOf(context).width,
//                 height: MediaQuery.sizeOf(context).height,
//                 alignment: Alignment.center,
//                 child: Text(
//                   appLocalization.noReelsMessage,
//                   textAlign: TextAlign.center,
//                   style: style.bold24?.copyWith(color: Colors.white),
//                 ),
//               );
//             }
//             return Container(
//               color: Colors.black,
//               width: MediaQuery.sizeOf(context).width,
//               height: MediaQuery.sizeOf(context).height,
//               alignment: Alignment.center,
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
//
// class FavData {
//   bool isLiked;
//   int reelsCount;
//
//   // Constructor to initialize the values
//   FavData({
//     required this.isLiked,
//     required this.reelsCount,
//   });
//
//   // A method to convert the object to a map
//   Map<String, dynamic> toMap() {
//     return {
//       'isLiked': isLiked,
//       'reelsCount': reelsCount,
//     };
//   }
//
//   // A method to create an object from a map
//   factory FavData.fromMap(Map<String, dynamic> map) {
//     return FavData(
//       isLiked: map['isLiked'] ?? false,
//       reelsCount: map['reelsCount'] ?? 0,
//     );
//   }
// }

// import 'dart:async';
//
// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/core/network/auth_service.dart';
// import 'package:daiv/module/reels/data/model/reels_model.dart';
// import 'package:daiv/module/reels/domain/repositories/reel_repository_impl.dart';
// import 'package:daiv/module/reels/presentation/bloc/reel_bloc.dart';
// import 'package:daiv/module/reels/presentation/screens/widgets/reels_player.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
// import 'package:daiv/utils/constants/routes_name.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
// import 'package:video_player/video_player.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'arguments/add_reel_screen_args.dart';
//
// class ReelsLandingPage extends StatefulWidget {
//   final String? initialReelUrl; // optional external URL
//   const ReelsLandingPage({super.key, this.initialReelUrl});
//
//   @override
//   State<ReelsLandingPage> createState() => _ReelsLandingPageState();
// }
//
// class _ReelsLandingPageState extends State<ReelsLandingPage> {
//   late ReelBloc reelBloc;
//   late VideoPlayerController playerController;
//   bool isLoading = false;
//
//   List<ReelContent> reels = [];
//   List<FavData> favData = [];
//   int currentIndex = 0;
//
//   bool isMuted = false; // mute state
//   bool showMuteIcon = false; // show icon
//   Timer? _iconTimer; // hide icon timer
//
//   void _toggleMute() {
//     if (playerController.value.volume == 0) {
//       playerController.setVolume(1);
//       setState(() {
//         isMuted = false;
//         showMuteIcon = true;
//       });
//     } else {
//       playerController.setVolume(0);
//       setState(() {
//         isMuted = true;
//         showMuteIcon = true;
//       });
//     }
//
//     _iconTimer?.cancel();
//     _iconTimer = Timer(const Duration(seconds: 1), () {
//       setState(() {
//         showMuteIcon = false;
//       });
//     });
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     reelBloc = ReelBloc(reelApi: ReelApiImpl())..add(GetReels());
//
//     if (widget.initialReelUrl != null) {
//       // Add external URL reel
//       reels.add(
//         ReelContent(
//           reels: Reel(
//             reelsVideo: ReelsVideo(
//               filePath: widget.initialReelUrl!,
//               fileName: '',
//               fileType: '',
//               fileSizeInBytes: 99,
//               etag: '',
//             ),
//             createdBy: 0,
//             profilePicturePath: '',
//             fullName: '',
//             following: false,
//             likeCount: 0,
//             id: 1,
//             description: '',
//             duration: '',
//             createdAt: DateTime(DateTime.april),
//             updatedAt: DateTime(DateTime.april),
//           ),
//           userReelInteraction: UserReelInteraction(
//             liked: false,
//             id: 1,
//             shareFrequency: 1,
//             watchFrequency: 1,
//             watchDuration: 1,
//             shared: true,
//           ),
//         ),
//       );
//
//       favData.add(FavData(isLiked: false, reelsCount: 0));
//     }
//   }
//
//   @override
//   void dispose() {
//     _iconTimer?.cancel();
//     super.dispose();
//   }
//
//   void precacheVideo(String url) async {
//     final controller = VideoPlayerController.networkUrl(Uri.parse(url));
//     await controller.initialize();
//     controller.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     final appLocalization = AppLocalizations.of(context)!;
//
//     return BlocProvider(
//       create: (context) => reelBloc,
//       child: CustomScaffold(
//         backgroundColor: Colors.black,
//         extendBody: false,
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           title: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               10.wGap,
//               Text(
//                 appLocalization.clips,
//                 style: style.bold16?.copyWith(color: Colors.white),
//               ),
//               const Spacer(),
//               BlocBuilder<ReelBloc, ReelState>(
//                 builder: (context, state) {
//                   return Visibility(
//                     visible: reels.isNotEmpty,
//                     child: GestureDetector(
//                       onTap: !AuthService.isLoggedIn
//                           ? () {
//                               showLoginPromptDialog(context);
//                             }
//                           : () {
//                               if (playerController.value.isPlaying) {
//                                 playerController.pause();
//                               }
//                               context.push(
//                                 Routes.addReelScreen,
//                                 extra: AddReelScreenArgs(reelBlocCtx: context),
//                               );
//                             },
//                       child: const Icon(
//                         Icons.camera_alt_outlined,
//                         color: Colors.white,
//                         size: 25,
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//         body: BlocConsumer<ReelBloc, ReelState>(
//           listener: (context, state) {
//             if (state is ReelsLoadingState) {
//               isLoading = true;
//             }
//             if (state is Reels) {
//               isLoading = false;
//               if (widget.initialReelUrl != null && reels.length == 1) {
//                 // append API reels after external URL
//                 reels.addAll(state.data.content);
//               } else {
//                 reels = state.data.content;
//               }
//
//               favData = List.generate(
//                 reels.length,
//                 (idx) => FavData(
//                   isLiked: reels[idx].userReelInteraction.liked,
//                   reelsCount: reels[idx].reels.likeCount,
//                 ),
//               );
//             }
//           },
//           builder: (context, state) {
//             if (isLoading) {
//               return Container(
//                 color: Colors.black,
//                 width: MediaQuery.sizeOf(context).width,
//                 height: MediaQuery.sizeOf(context).height,
//                 alignment: Alignment.center,
//                 child: const CircularProgressIndicator(),
//               );
//             }
//
//             if (!isLoading && reels.isNotEmpty) {
//               return PageView.builder(
//                 itemCount: reels.length,
//                 scrollDirection: Axis.vertical,
//                 onPageChanged: (index) {
//                   currentIndex = index;
//
//                   // Lazy-load next video
//                   if (index + 1 < reels.length) {
//                     precacheVideo(reels[index + 1].reels.reelsVideo.filePath);
//                   }
//                 },
//                 itemBuilder: (ctx, idx) {
//                   return GestureDetector(
//                     onTap: _toggleMute,
//                     child: Stack(
//                       alignment: Alignment.center,
//                       children: [
//                         ReelsPlayer(
//                           index: idx,
//                           reelContent: reels[idx],
//                           player: (controller) {
//                             playerController = controller;
//                             playerController.setVolume(isMuted ? 0 : 1);
//                           },
//                           onLike: (id, isLiked, count) {
//                             setState(() {
//                               favData[idx] =
//                                   FavData(isLiked: isLiked, reelsCount: count);
//                             });
//                             reelBloc.add(InteractWithReelEvent(
//                                 reelId: id, isLiked: isLiked));
//                           },
//                           favData: [],
//                           isLiked: favData[idx].isLiked,
//                           reelsCount: favData[idx].reelsCount,
//                         ),
//                         if (showMuteIcon)
//                           Container(
//                             decoration: BoxDecoration(
//                               color: Colors.black.withOpacity(0.5),
//                               shape: BoxShape.circle,
//                             ),
//                             padding: const EdgeInsets.all(12),
//                             child: Icon(
//                               isMuted ? Icons.volume_off : Icons.volume_up,
//                               color: Colors.white,
//                               size: 40,
//                             ),
//                           ),
//                       ],
//                     ),
//                   );
//                 },
//               );
//             }
//
//             if (!isLoading && reels.isEmpty) {
//               return Container(
//                 color: Colors.black,
//                 width: MediaQuery.sizeOf(context).width,
//                 height: MediaQuery.sizeOf(context).height,
//                 alignment: Alignment.center,
//                 child: Text(
//                   appLocalization.noReelsMessage,
//                   textAlign: TextAlign.center,
//                   style: style.bold24?.copyWith(color: Colors.white),
//                 ),
//               );
//             }
//
//             return Container(
//               color: Colors.black,
//               width: MediaQuery.sizeOf(context).width,
//               height: MediaQuery.sizeOf(context).height,
//               alignment: Alignment.center,
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
//
// class FavData {
//   bool isLiked;
//   int reelsCount;
//
//   FavData({required this.isLiked, required this.reelsCount});
//
//   Map<String, dynamic> toMap() =>
//       {'isLiked': isLiked, 'reelsCount': reelsCount};
//
//   factory FavData.fromMap(Map<String, dynamic> map) => FavData(
//       isLiked: map['isLiked'] ?? false, reelsCount: map['reelsCount'] ?? 0);
// }

/// New Reel Widget With Lazy Loading

//
// import 'dart:async';
//
// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/core/network/auth_service.dart';
// import 'package:daiv/module/reels/data/model/reels_model.dart';
// import 'package:daiv/module/reels/domain/repositories/reel_repository_impl.dart';
// import 'package:daiv/module/reels/presentation/bloc/reel_bloc.dart';
// import 'package:daiv/module/reels/presentation/screens/widgets/reels_player.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
// import 'package:daiv/utils/constants/routes_name.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
// import 'package:video_player/video_player.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'arguments/add_reel_screen_args.dart';
//
// class ReelsLandingPage extends StatefulWidget {
//   final String? initialReelUrl;
//   const ReelsLandingPage({super.key, this.initialReelUrl});
//
//   @override
//   State<ReelsLandingPage> createState() => _ReelsLandingPageState();
// }
//
// class _ReelsLandingPageState extends State<ReelsLandingPage> {
//   final ReelBloc reelBloc = ReelBloc(reelApi: ReelApiImpl())..add(GetReels());
//   ReelsModel? response;
//   List<FavData> favData = [];
//   bool isLoading = false;
//
//   bool isMuted = false;
//   bool showMuteIcon = false;
//   Timer? _iconTimer;
//
//   Map<int, VideoPlayerController> _controllers = {}; // controllers map
//   int currentIndex = 0;
//
//   List<ReelContent> reels = [];
//
//   @override
//   void initState() {
//     super.initState();
//     // If external URL passed, add first
//     if (widget.initialReelUrl != null && widget.initialReelUrl!.isNotEmpty) {
//       // Add external URL reel
//       reels.add(
//         ReelContent(
//           reels: Reel(
//             reelsVideo: ReelsVideo(
//               filePath: widget.initialReelUrl!,
//               fileName: '',
//               fileType: '',
//               fileSizeInBytes: 99,
//               etag: '',
//             ),
//             createdBy: 0,
//             profilePicturePath: '',
//             fullName: '',
//             following: false,
//             likeCount: 0,
//             id: 1,
//             description: '',
//             duration: '',
//             createdAt: DateTime(DateTime.april),
//             updatedAt: DateTime(DateTime.april),
//           ),
//           userReelInteraction: UserReelInteraction(
//             liked: false,
//             id: 1,
//             shareFrequency: 1,
//             watchFrequency: 1,
//             watchDuration: 1,
//             shared: true,
//           ),
//         ),
//       );
//       setState(() {
//         isLoading = false;
//       });
//
//       favData.add(FavData(isLiked: false, reelsCount: 0));
//     }
//
//     // Listen to Bloc and append API data
//     reelBloc.stream.listen((state) {
//       if (state is ReelsLoadingState) {
//         setState(() => isLoading = true);
//       }
//       if (state is Reels) {
//         setState(() {
//           response = state.data;
//           isLoading = false;
//
//           // Append API reels after external URL (if any)
//           for (int idx = 0; idx < response!.content.length; idx++) {
//             final reel = response!.content[idx];
//             reels.add(reel);
//
//             // FavData handling
//             favData.add(FavData(
//               isLiked: reel.userReelInteraction.liked,
//               reelsCount: reel.reels.likeCount,
//             ));
//           }
//
//           // Initialize first video
//           if (reels.isNotEmpty) _initializeController(0);
//           // Preload next video
//           if (reels.length > 1) _initializeController(1);
//         });
//       }
//     });
//   }
//
//   void _toggleMute() {
//     if (_controllers[currentIndex] == null) return;
//
//     final controller = _controllers[currentIndex]!;
//     if (controller.value.volume == 0) {
//       controller.setVolume(1);
//       setState(() {
//         isMuted = false;
//         showMuteIcon = true;
//       });
//     } else {
//       controller.setVolume(0);
//       setState(() {
//         isMuted = true;
//         showMuteIcon = true;
//       });
//     }
//
//     _iconTimer?.cancel();
//     _iconTimer = Timer(const Duration(seconds: 1), () {
//       setState(() {
//         showMuteIcon = false;
//       });
//     });
//   }
//
//   void _initializeController(int idx) async {
//     if (_controllers.containsKey(idx)) return;
//
//     final controller = VideoPlayerController.networkUrl(
//         Uri.parse(reels[idx].reels.reelsVideo.filePath));
//     _controllers[idx] = controller;
//     await controller.initialize();
//     controller.setLooping(true);
//     controller.setVolume(isMuted ? 0 : 1);
//
//     // Auto play if current index
//     if (idx == currentIndex) controller.play();
//
//     if (mounted) setState(() {});
//   }
//
//   @override
//   void dispose() {
//     _iconTimer?.cancel();
//     _controllers.forEach((key, ctrl) => ctrl.dispose());
//     reelBloc.close();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     print(".................reelsLandingPage.......${widget.initialReelUrl}");
//     print(".................reelsLandingPage.......${widget.initialReelUrl}");
//     print(".................reelsLandingPage.......${widget.initialReelUrl}");
//     print(".................reelsLandingPage.......${widget.initialReelUrl}");
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     final appLocalization = AppLocalizations.of(context)!;
//
//     return BlocProvider(
//       create: (context) => reelBloc,
//       child: CustomScaffold(
//         backgroundColor: Colors.black,
//         extendBody: false,
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           title: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               10.wGap,
//               Text(
//                 appLocalization.clips,
//                 style: style.bold16?.copyWith(color: Colors.white),
//               ),
//               const Spacer(),
//               Visibility(
//                 visible: reels.isNotEmpty,
//                 child: GestureDetector(
//                   onTap: !AuthService.isLoggedIn
//                       ? () => showLoginPromptDialog(context)
//                       : () {
//                           final controller = _controllers[currentIndex];
//                           if (controller != null &&
//                               controller.value.isPlaying) {
//                             controller.pause();
//                           }
//                           context.push(
//                             Routes.addReelScreen,
//                             extra: AddReelScreenArgs(reelBlocCtx: context),
//                           );
//                         },
//                   child: const Icon(
//                     Icons.camera_alt_outlined,
//                     color: Colors.white,
//                     size: 25,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         body: isLoading
//             ? const Center()
//             : PageView.builder(
//                 itemCount: reels.length,
//                 scrollDirection: Axis.vertical,
//                 onPageChanged: (index) {
//                   // Pause previous
//                   if (_controllers.containsKey(currentIndex)) {
//                     _controllers[currentIndex]!.pause();
//                   }
//                   currentIndex = index;
//
//                   // Play current
//                   if (_controllers.containsKey(index)) {
//                     _controllers[index]!.play();
//                   } else {
//                     _initializeController(index);
//                   }
//
//                   // Preload next
//                   if (index + 1 < reels.length) {
//                     _initializeController(index + 1);
//                   }
//                 },
//                 itemBuilder: (ctx, idx) {
//                   final controller = _controllers[idx];
//                   return GestureDetector(
//                     onTap: _toggleMute,
//                     child: Stack(
//                       alignment: Alignment.center,
//                       children: [
//                         controller != null && controller.value.isInitialized
//                             ? VideoPlayer(controller)
//                             : const Center(child: CircularProgressIndicator()),
//                         if (showMuteIcon)
//                           Container(
//                             decoration: BoxDecoration(
//                               color: Colors.black.withOpacity(0.5),
//                               shape: BoxShape.circle,
//                             ),
//                             padding: const EdgeInsets.all(12),
//                             child: Icon(
//                               isMuted ? Icons.volume_off : Icons.volume_up,
//                               color: Colors.white,
//                               size: 40,
//                             ),
//                           ),
//                         // ReelsPlayer overlay
//                         ReelsPlayer(
//                           index: idx,
//                           reelContent: reels[idx],
//                           player: (_) {},
//                           onLike: (int id, bool liked, int count) {
//                             setState(() {
//                               favData[idx] =
//                                   FavData(isLiked: liked, reelsCount: count);
//                             });
//                           },
//                           favData: [],
//                           isLiked: favData[idx].isLiked,
//                           reelsCount: favData[idx].reelsCount,
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//       ),
//     );
//   }
// }
//
// class FavData {
//   bool isLiked;
//   int reelsCount;
//
//   FavData({required this.isLiked, required this.reelsCount});
//
//   Map<String, dynamic> toMap() => {
//         'isLiked': isLiked,
//         'reelsCount': reelsCount,
//       };
//
//   factory FavData.fromMap(Map<String, dynamic> map) => FavData(
//         isLiked: map['isLiked'] ?? false,
//         reelsCount: map['reelsCount'] ?? 0,
//       );
// }

import 'dart:async';

import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/reels/data/model/reels_model.dart';
import 'package:daiv/module/reels/domain/repositories/reel_repository_impl.dart';
import 'package:daiv/module/reels/presentation/bloc/reel_bloc.dart';
import 'package:daiv/module/reels/presentation/screens/widgets/reels_player.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/widget/video_card_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'arguments/add_reel_screen_args.dart';

class ReelsLandingPage extends StatefulWidget {
  final String? initialReelUrl;
  final bool? isLiked;
  final int? id;
  final int? count;
  final int? bookId;

  const ReelsLandingPage(
      {super.key,
      this.initialReelUrl,
      this.id = 0,
      this.isLiked = false,
      this.count = 0,
      this.bookId = 0});

  @override
  State<ReelsLandingPage> createState() => _ReelsLandingPageState();
}

class _ReelsLandingPageState extends State<ReelsLandingPage> {
  final ReelBloc reelBloc = ReelBloc(reelApi: ReelApiImpl())..add(GetReels());
  final Map<int, VideoPlayerController> _controllers = {};

  List<ReelContent> reels = [];
  List<FavData> favData = [];
  ReelsModel? response;
  int currentIndex = 0;
  bool isLoading = false;

  bool isMuted = false;
  bool showMuteIcon = false;
  Timer? _iconTimer;
  bool isAdmin = false;

  @override
  void initState() {
    super.initState();

    // If an external video URL is passed, make it the first reel
    if (widget.initialReelUrl != null && widget.initialReelUrl!.isNotEmpty) {
      isAdmin = true;
      reels.add(
        ReelContent(
          reels: Reel(
              reelsVideo: ReelsVideo(
                filePath: widget.initialReelUrl!,
                fileName: '',
                fileType: '',
                fileSizeInBytes: 99,
                etag: '',
              ),
              createdBy: 0,
              profilePicturePath: '',
              fullName: 'Daiv',
              following: false,
              likeCount: widget.count ?? 0,
              id: widget.id ?? 0,
              description: '',
              duration: '',
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
              isAdmin: true,
              pujaId: widget.bookId ?? 0),
          userReelInteraction: UserReelInteraction(
            liked: true,
            id: widget.id ?? 0,
            shareFrequency: 0,
            watchFrequency: 0,
            watchDuration: 0,
            shared: false,
          ),
        ),
      );
      favData.add(FavData(
        isLiked: widget.isLiked ?? false,
        reelsCount: widget.count ?? 0,
      ));
      _initializeController(0); // start first reel immediately
    }

    // Listen to bloc for API reels
    reelBloc.stream.listen((state) {
      if (!mounted) return; // prevent after-dispose crash
      if (state is ReelsLoadingState) {
        setState(() => isLoading = true);
      }
      if (state is Reels) {
        setState(() {
          isLoading = false;
          response = state.data;

          // Append API reels after external URL
          for (final reel in response!.content) {
            reels.add(reel);
            favData.add(FavData(
              isLiked: reel.userReelInteraction.liked,
              reelsCount: reel.reels.likeCount,
            ));
          }

          // Preload first two reels if available
          if (reels.isNotEmpty && !_controllers.containsKey(0)) {
            _initializeController(0);
          }
          if (reels.length > 1) _initializeController(1);
        });
      }
    });
  }

  void _initializeController(int idx) async {
    if (_controllers.containsKey(idx)) return;
    if (idx >= reels.length) return;

    final url = reels[idx].reels.reelsVideo.filePath;
    final controller = VideoPlayerController.networkUrl(Uri.parse(url));
    _controllers[idx] = controller;

    await controller.initialize();
    if (!mounted) return;

    controller.setLooping(true);
    controller.setVolume(isMuted ? 0 : 1);

    // Autoplay current reel
    if (idx == currentIndex) controller.play();

    if (mounted) setState(() {});
  }

  void _toggleMute() {
    print("clicked");
    final controller = _controllers[currentIndex];
    if (controller == null) return;

    if (controller.value.volume == 0) {
      controller.setVolume(1);
      isMuted = false;
    } else {
      controller.setVolume(0);
      isMuted = true;
    }

    setState(() => showMuteIcon = true);

    _iconTimer?.cancel();
    _iconTimer = Timer(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() => showMuteIcon = false);
    });
  }

  @override
  void dispose() {
    _iconTimer?.cancel();
    _controllers.forEach((_, ctrl) => ctrl.dispose());
    reelBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (_) => reelBloc,
      child: CustomScaffold(
        backgroundColor: Colors.black,
        extendBody: false,
        // appBar: AppBar(
        //   backgroundColor: Colors.transparent,
        //   leading: SizedBox(),
        //   title: Container(
        //     width: MediaQuery.of(context).size.width,
        //     decoration: BoxDecoration(
        //       boxShadow: [
        //         BoxShadow(
        //           blurRadius: 20,
        //           spreadRadius: 3,
        //           color: Colors.transparent.withOpacity(0.3),
        //           offset: const Offset(0, 0),
        //         ),
        //       ],
        //     ),
        //     child: Row(
        //       children: [
        //         10.wGap,
        //         Text(appLocalization.clips,
        //             style: style.bold16?.copyWith(color: Colors.white)),
        //         const Spacer(),
        //         if (reels.isNotEmpty)
        //           GestureDetector(
        //             onTap: !AuthService.isLoggedIn
        //                 ? () => showLoginPromptDialog(context)
        //                 : () {
        //                     final ctrl = _controllers[currentIndex];
        //                     if (ctrl != null && ctrl.value.isPlaying) {
        //                       ctrl.pause();
        //                     }
        //                     context.push(
        //                       Routes.addReelScreen,
        //                       extra: AddReelScreenArgs(reelBlocCtx: context),
        //                     );
        //                   },
        //             child: const Icon(Icons.camera_alt_outlined,
        //                 color: Colors.white, size: 25),
        //           ),
        //       ],
        //     ),
        //   ),
        // ),
        body: isLoading && reels.isEmpty
            ? const Center(child: VideoCardShimmer())
            : PageView.builder(
                itemCount: reels.length,
                scrollDirection: Axis.vertical,
                onPageChanged: (index) {
                  // pause old
                  if (_controllers.containsKey(currentIndex)) {
                    _controllers[currentIndex]!.pause();
                  }
                  currentIndex = index;

                  // play current
                  if (_controllers.containsKey(index)) {
                    _controllers[index]!.play();
                  } else {
                    _initializeController(index);
                  }

                  // preload next
                  if (index + 1 < reels.length) {
                    _initializeController(index + 1);
                  }
                },
                itemBuilder: (ctx, idx) {
                  final controller = _controllers[idx];
                  return GestureDetector(
                    onTap: _toggleMute,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        controller != null && controller.value.isInitialized
                            ? VideoPlayer(controller)
                            : const Center(
                                child: const Center(child: VideoCardShimmer())),
                        if (showMuteIcon)
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.5),
                              shape: BoxShape.circle,
                            ),
                            padding: const EdgeInsets.all(12),
                            child: Icon(
                              isMuted ? Icons.volume_off : Icons.volume_up,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                        // overlays
                        ReelsPlayer(
                          index: idx,
                          reelContent: reels[idx],
                          player: (_) {},
                          onLike: (int id, bool isLiked, int count) {
                            if (isLiked) {
                              favData[idx] =
                                  FavData(isLiked: true, reelsCount: count);
                            } else {
                              favData[idx] =
                                  FavData(isLiked: false, reelsCount: count);
                            }
                          },
                          // onLike: (id, liked, count) {
                          //   setState(() {
                          //     favData[idx] =
                          //         FavData(isLiked: liked, reelsCount: count);
                          //   });
                          // },
                          favData: [],
                          isLiked: favData[idx].isLiked,
                          reelsCount: favData[idx].reelsCount,
                          isAdmin: reels[idx].reels.isAdmin ?? false,
                        ),

                        Positioned(
                          top: 40,
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 100,
                                  spreadRadius: 1,
                                  color: Colors.transparent.withOpacity(0.3),
                                  offset: const Offset(0, 0),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Row(
                                children: [
                                  10.wGap,
                                  Text(appLocalization.clips,
                                      style: style.bold16
                                          ?.copyWith(color: Colors.white)),
                                  const Spacer(),
                                  if (reels.isNotEmpty)
                                    GestureDetector(
                                      onTap: !AuthService.isLoggedIn
                                          ? () => showLoginPromptDialog(context)
                                          : () {
                                              final ctrl =
                                                  _controllers[currentIndex];
                                              if (ctrl != null &&
                                                  ctrl.value.isPlaying) {
                                                ctrl.pause();
                                              }
                                              context.push(
                                                Routes.addReelScreen,
                                                extra: AddReelScreenArgs(
                                                    reelBlocCtx: context),
                                              );
                                            },
                                      child: const Icon(
                                          Icons.camera_alt_outlined,
                                          color: Colors.white,
                                          size: 25),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class FavData {
  bool isLiked;
  int reelsCount;

  FavData({required this.isLiked, required this.reelsCount});
}
