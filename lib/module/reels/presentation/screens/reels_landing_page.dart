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

// class ReelsLandingPage extends StatefulWidget {
//   final String? initialReelUrl;
//   final bool? isLiked;
//   final int? id;
//   final int? count;
//   final int? bookId;
//
//   const ReelsLandingPage(
//       {super.key,
//       this.initialReelUrl,
//       this.id = 0,
//       this.isLiked = false,
//       this.count = 0,
//       this.bookId = 0});
//
//   @override
//   State<ReelsLandingPage> createState() => _ReelsLandingPageState();
// }
//
// class _ReelsLandingPageState extends State<ReelsLandingPage> {
//   final ReelBloc reelBloc = ReelBloc(reelApi: ReelApiImpl())..add(GetReels());
//   final Map<int, VideoPlayerController> _controllers = {};
//
//   List<ReelContent> reels = [];
//   List<FavData> favData = [];
//   ReelsModel? response;
//   int currentIndex = 0;
//   bool isLoading = false;
//
//   bool isMuted = false;
//   bool showMuteIcon = false;
//   Timer? _iconTimer;
//   bool isAdmin = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // If an external video URL is passed, make it the first reel
//     if (widget.initialReelUrl != null && widget.initialReelUrl!.isNotEmpty) {
//       isAdmin = true;
//       reels.add(
//         ReelContent(
//           reels: Reel(
//               reelsVideo: ReelsVideo(
//                 filePath: widget.initialReelUrl!,
//                 fileName: '',
//                 fileType: '',
//                 fileSizeInBytes: 99,
//                 etag: '',
//               ),
//               createdBy: 0,
//               profilePicturePath: '',
//               fullName: 'Daiv',
//               following: false,
//               likeCount: widget.count ?? 0,
//               id: widget.id ?? 0,
//               description: '',
//               duration: '',
//               createdAt: DateTime.now(),
//               updatedAt: DateTime.now(),
//               isAdmin: true,
//               pujaId: widget.bookId ?? 0),
//           userReelInteraction: UserReelInteraction(
//             liked: true,
//             id: widget.id ?? 0,
//             shareFrequency: 0,
//             watchFrequency: 0,
//             watchDuration: 0,
//             shared: false,
//           ),
//         ),
//       );
//       favData.add(FavData(
//         isLiked: widget.isLiked ?? false,
//         reelsCount: widget.count ?? 0,
//       ));
//       _initializeController(0); // start first reel immediately
//     }
//
//     // Listen to bloc for API reels
//     reelBloc.stream.listen((state) {
//       if (!mounted) return; // prevent after-dispose crash
//       if (state is ReelsLoadingState) {
//         setState(() => isLoading = true);
//       }
//       if (state is Reels) {
//         setState(() {
//           isLoading = false;
//           response = state.data;
//
//           // Append API reels after external URL
//           for (final reel in response!.content) {
//             reels.add(reel);
//             favData.add(FavData(
//               isLiked: reel.userReelInteraction.liked,
//               reelsCount: reel.reels.likeCount,
//             ));
//           }
//
//           // Preload first two reels if available
//           if (reels.isNotEmpty && !_controllers.containsKey(0)) {
//             _initializeController(0);
//           }
//           if (reels.length > 1) _initializeController(1);
//         });
//       }
//     });
//   }
//
//   void _initializeController(int idx) async {
//     if (_controllers.containsKey(idx)) return;
//     if (idx >= reels.length) return;
//
//     final url = reels[idx].reels.reelsVideo.filePath;
//     final controller = VideoPlayerController.networkUrl(Uri.parse(url));
//     _controllers[idx] = controller;
//
//     await controller.initialize();
//     if (!mounted) return;
//
//     controller.setLooping(true);
//     controller.setVolume(isMuted ? 0 : 1);
//
//     // Autoplay current reel
//     if (idx == currentIndex) controller.play();
//
//     if (mounted) setState(() {});
//   }
//
//   void _toggleMute() {
//     print("clicked");
//     final controller = _controllers[currentIndex];
//     if (controller == null) return;
//
//     if (controller.value.volume == 0) {
//       controller.setVolume(1);
//       isMuted = false;
//     } else {
//       controller.setVolume(0);
//       isMuted = true;
//     }
//
//     setState(() => showMuteIcon = true);
//
//     _iconTimer?.cancel();
//     _iconTimer = Timer(const Duration(seconds: 1), () {
//       if (!mounted) return;
//       setState(() => showMuteIcon = false);
//     });
//   }
//
//   @override
//   void dispose() {
//     _iconTimer?.cancel();
//     _controllers.forEach((_, ctrl) => ctrl.dispose());
//     reelBloc.close();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     final appLocalization = AppLocalizations.of(context)!;
//
//     return BlocProvider(
//       create: (_) => reelBloc,
//       child: CustomScaffold(
//         backgroundColor: Colors.black,
//         extendBody: false,
//         // appBar: AppBar(
//         //   backgroundColor: Colors.transparent,
//         //   leading: SizedBox(),
//         //   title: Container(
//         //     width: MediaQuery.of(context).size.width,
//         //     decoration: BoxDecoration(
//         //       boxShadow: [
//         //         BoxShadow(
//         //           blurRadius: 20,
//         //           spreadRadius: 3,
//         //           color: Colors.transparent.withOpacity(0.3),
//         //           offset: const Offset(0, 0),
//         //         ),
//         //       ],
//         //     ),
//         //     child: Row(
//         //       children: [
//         //         10.wGap,
//         //         Text(appLocalization.clips,
//         //             style: style.bold16?.copyWith(color: Colors.white)),
//         //         const Spacer(),
//         //         if (reels.isNotEmpty)
//         //           GestureDetector(
//         //             onTap: !AuthService.isLoggedIn
//         //                 ? () => showLoginPromptDialog(context)
//         //                 : () {
//         //                     final ctrl = _controllers[currentIndex];
//         //                     if (ctrl != null && ctrl.value.isPlaying) {
//         //                       ctrl.pause();
//         //                     }
//         //                     context.push(
//         //                       Routes.addReelScreen,
//         //                       extra: AddReelScreenArgs(reelBlocCtx: context),
//         //                     );
//         //                   },
//         //             child: const Icon(Icons.camera_alt_outlined,
//         //                 color: Colors.white, size: 25),
//         //           ),
//         //       ],
//         //     ),
//         //   ),
//         // ),
//         body: isLoading && reels.isEmpty
//             ? const Center(child: VideoCardShimmer())
//             : PageView.builder(
//                 itemCount: reels.length,
//                 scrollDirection: Axis.vertical,
//                 onPageChanged: (index) {
//                   // pause old
//                   if (_controllers.containsKey(currentIndex)) {
//                     _controllers[currentIndex]!.pause();
//                   }
//                   currentIndex = index;
//
//                   // play current
//                   if (_controllers.containsKey(index)) {
//                     _controllers[index]!.play();
//                   } else {
//                     _initializeController(index);
//                   }
//
//                   // preload next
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
//                             : const Center(
//                                 child: const Center(child: VideoCardShimmer())),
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
//                         // overlays
//                         ReelsPlayer(
//                           index: idx,
//                           reelContent: reels[idx],
//                           player: (_) {},
//                           onLike: (int id, bool isLiked, int count) {
//                             if (isLiked) {
//                               favData[idx] =
//                                   FavData(isLiked: true, reelsCount: count);
//                             } else {
//                               favData[idx] =
//                                   FavData(isLiked: false, reelsCount: count);
//                             }
//                           },
//                           // onLike: (id, liked, count) {
//                           //   setState(() {
//                           //     favData[idx] =
//                           //         FavData(isLiked: liked, reelsCount: count);
//                           //   });
//                           // },
//                           favData: [],
//                           isLiked: favData[idx].isLiked,
//                           reelsCount: favData[idx].reelsCount,
//                           isAdmin: reels[idx].reels.isAdmin ?? false,
//                         ),
//
//                         Positioned(
//                           top: 40,
//                           child: Container(
//                             width: MediaQuery.of(context).size.width,
//                             decoration: BoxDecoration(
//                               boxShadow: [
//                                 BoxShadow(
//                                   blurRadius: 100,
//                                   spreadRadius: 1,
//                                   color: Colors.transparent.withOpacity(0.3),
//                                   offset: const Offset(0, 0),
//                                 ),
//                               ],
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(12.0),
//                               child: Row(
//                                 children: [
//                                   10.wGap,
//                                   Text(appLocalization.clips,
//                                       style: style.bold16
//                                           ?.copyWith(color: Colors.white)),
//                                   const Spacer(),
//                                   if (reels.isNotEmpty)
//                                     GestureDetector(
//                                       onTap: !AuthService.isLoggedIn
//                                           ? () => showLoginPromptDialog(context)
//                                           : () {
//                                               final ctrl =
//                                                   _controllers[currentIndex];
//                                               if (ctrl != null &&
//                                                   ctrl.value.isPlaying) {
//                                                 ctrl.pause();
//                                               }
//                                               context.push(
//                                                 Routes.addReelScreen,
//                                                 extra: AddReelScreenArgs(
//                                                     reelBlocCtx: context),
//                                               );
//                                             },
//                                       child: const Icon(
//                                           Icons.camera_alt_outlined,
//                                           color: Colors.white,
//                                           size: 25),
//                                     ),
//                                 ],
//                               ),
//                             ),
//                           ),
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
// }
///.  with Caching
///

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

// --- keep your existing imports used in your project: routes, localization, assets, widgets, blocs, models
// import 'package:your_app/...';

class ReelsLandingPage extends StatefulWidget {
  final String? initialReelUrl;
  final bool? isLiked;
  final int? id;
  final int? count;
  final int? bookId;

  const ReelsLandingPage({
    super.key,
    this.initialReelUrl,
    this.id = 0,
    this.isLiked = false,
    this.count = 0,
    this.bookId = 0,
  });

  @override
  State<ReelsLandingPage> createState() => _ReelsLandingPageState();
}

class _ReelsLandingPageState extends State<ReelsLandingPage> {
  // --- your ReelBloc and api impl (same as before)
  final ReelBloc reelBloc = ReelBloc(reelApi: ReelApiImpl())..add(GetReels());

  /// Map of index -> controller (parent owns controllers)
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

  Timer? _scrollDebounce;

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
            pujaId: widget.bookId ?? 0,
          ),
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

      // initialise first controller
      _initializeController(0);
    }

    // Listen to bloc for API reels
    reelBloc.stream.listen((state) {
      if (!mounted) return;
      if (state is ReelsLoadingState) {
        setState(() => isLoading = true);
      }
      if (state is Reels) {
        setState(() {
          isLoading = false;
          response = state.data;

          final initialLength = reels.length;

          // Append API reels
          for (final reel in response!.content) {
            reels.add(reel);
            favData.add(FavData(
              isLiked: reel.userReelInteraction.liked,
              reelsCount: reel.reels.likeCount,
            ));
          }

          // Preload first few newly added reels
          for (int i = initialLength;
              i < initialLength + 3 && i < reels.length;
              i++) {
            _initializeController(i);
          }
        });
      }
    });
  }

  /// Initialize and cache controller for index `idx`.
  Future<void> _initializeController(int idx) async {
    if (!mounted) return;
    if (idx < 0 || idx >= reels.length) return;

    // If already initialized fully, nothing to do
    if (_controllers[idx]?.value.isInitialized == true) return;

    // If a controller object already exists (initializing), don't create another
    if (_controllers.containsKey(idx)) return;

    final url = reels[idx].reels.reelsVideo.filePath;
    try {
      VideoPlayerController controller;

      // Check if file is already cached to avoid waiting for full download
      final fileInfo = await DefaultCacheManager().getFileFromCache(url);

      if (fileInfo != null) {
        controller = VideoPlayerController.file(fileInfo.file);
      } else {
        // Stream immediately for instant playback
        controller = VideoPlayerController.networkUrl(Uri.parse(url));
        // Download in background for future plays
        DefaultCacheManager().downloadFile(url).then(
              (_) {},
              onError: (e) => debugPrint('Background download failed: $e'),
            );
      }

      _controllers[idx] = controller;

      await controller.initialize();

      if (!mounted) return;
      controller.setLooping(true);
      controller.setVolume(isMuted ? 0 : 1);

      // Autoplay if it's the current index, or if it's the initial reel (index 0) upon launch
      if (idx == currentIndex ||
          (idx == 0 &&
              widget.initialReelUrl != null &&
              widget.initialReelUrl!.isNotEmpty)) {
        // ensure others paused
        _pauseAllExcept(idx);
        controller.play();
      }

      setState(() {});
    } catch (e, st) {
      // Log error but don't crash
      debugPrint('Failed to initialize controller for idx $idx: $e\n$st');
      // Optionally remove the placeholder controller if present
      if (_controllers[idx] != null) {
        try {
          _controllers[idx]!.dispose();
        } catch (_) {}
        _controllers.remove(idx);
      }
    }
  }

  void _pauseAllExcept(int exceptIndex) {
    _controllers.forEach((i, c) {
      if (i != exceptIndex && c.value.isPlaying) {
        c.pause();
      }
    });
  }

  void _toggleMute() {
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

  /// Debounced page change handler that preloads next 2 and previous 1
  void _onPageChangedDebounced(int index) {
    if (!mounted) return;

    // Pause old one
    if (_controllers.containsKey(currentIndex)) {
      try {
        _controllers[currentIndex]!.pause();
      } catch (_) {}
    }

    currentIndex = index;

    // Play or initialize current
    if (_controllers.containsKey(index) &&
        _controllers[index]!.value.isInitialized) {
      try {
        _controllers[index]!.play();
      } catch (_) {}
    } else {
      _initializeController(index);
    }

    // Preload next 2
    if (index + 1 < reels.length) _initializeController(index + 1);
    if (index + 2 < reels.length) _initializeController(index + 2);

    // Preload previous 1 (fix for upward scrolling shimmer)
    if (index - 1 >= 0) _initializeController(index - 1);

    // Optionally: dispose controllers far away to free memory (keep +/- 3)
    _cleanupControllers(keepAround: index, radius: 3);
  }

  void _cleanupControllers({required int keepAround, required int radius}) {
    final keys = _controllers.keys.toList();
    for (final k in keys) {
      if ((k < keepAround - radius) || (k > keepAround + radius)) {
        try {
          _controllers[k]?.dispose();
        } catch (_) {}
        _controllers.remove(k);
      }
    }
  }

  @override
  void dispose() {
    _scrollDebounce?.cancel();
    _iconTimer?.cancel();
    reelBloc.close();
    _controllers.forEach((_, ctrl) {
      try {
        ctrl.dispose();
      } catch (_) {}
    });
    _controllers.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (_) => reelBloc,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: isLoading && reels.isEmpty
            ? const Center(child: VideoCardShimmer())
            : PageView.builder(
                itemCount: reels.length,
                scrollDirection: Axis.vertical,
                onPageChanged: (index) {
                  _scrollDebounce?.cancel();
                  _scrollDebounce =
                      Timer(const Duration(milliseconds: 150), () {
                    _onPageChangedDebounced(index);
                  });
                },
                itemBuilder: (ctx, idx) {
                  final controller = _controllers[idx];

                  return GestureDetector(
                    onTap: _toggleMute,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // if controller ready, show it; otherwise shimmer
                        controller != null && controller.value.isInitialized
                            ? VideoPlayer(controller)
                            : const Center(child: VideoCardShimmer()),

                        // mute icon overlay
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

                        // overlays: pass controller to child
                        ReelsPlayer(
                          index: idx,
                          reelContent: reels[idx],
                          controller: controller,
                          onLike: (int id, bool liked, int count) {
                            // update parent favData
                            if (idx >= 0 && idx < favData.length) {
                              favData[idx] =
                                  FavData(isLiked: liked, reelsCount: count);
                            }
                            setState(() {});
                          },
                          isLiked: favData[idx].isLiked,
                          reelsCount: favData[idx].reelsCount,
                          isAdmin: reels[idx].reels.isAdmin ?? false,
                        ),

                        // Top bar (camera + title)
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
