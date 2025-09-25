// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:video_player/video_player.dart';
// import 'package:visibility_detector/visibility_detector.dart';
//
// class ClipModel {
//   final String id;
//   final String title;
//   final String thumbnailUrl;
//   final String previewUrl;
//
//   ClipModel({
//     required this.id,
//     required this.title,
//     required this.thumbnailUrl,
//     required this.previewUrl,
//   });
// }
//
// class ClipsRailWidget extends StatefulWidget {
//   const ClipsRailWidget({super.key});
//
//   @override
//   State<ClipsRailWidget> createState() => _ClipsRailWidgetState();
// }
//
// class _ClipsRailWidgetState extends State<ClipsRailWidget> {
//   final ScrollController _scrollController = ScrollController();
//   Timer? _autoScrollTimer;
//   bool _userInteracting = false;
//   bool _isVisible = false;
//
//   final List<ClipModel> clips = List.generate(10, (i) {
//     return ClipModel(
//       id: "$i",
//       title: "Clip #$i",
//       thumbnailUrl: "https://picsum.photos/id/${i + 10}/300/500",
//       previewUrl:
//           "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
//     );
//   });
//
//   int currentIndex = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     _startAutoScroll();
//   }
//
//   void _startAutoScroll() {
//     _autoScrollTimer?.cancel();
//     _autoScrollTimer = Timer.periodic(const Duration(seconds: 10), (_) {
//       if (!_userInteracting && _scrollController.hasClients) {
//         setState(() {
//           currentIndex = (currentIndex + 1) % (clips.length + 1);
//         });
//         _scrollController.animateTo(
//           currentIndex * 220.0, // card width + spacing
//           duration: const Duration(milliseconds: 500),
//           curve: Curves.easeInOut,
//         );
//       }
//     });
//   }
//
//   void _onUserScrollStart() {
//     _autoScrollTimer?.cancel();
//     _userInteracting = true;
//   }
//
//   void _onUserScrollEnd() {
//     _userInteracting = false;
//
//     // Figure out the current index after user scroll
//     if (_scrollController.hasClients) {
//       final pos = _scrollController.offset / 220.0;
//       setState(() {
//         currentIndex = pos.round().clamp(0, clips.length);
//       });
//     }
//
//     Future.delayed(const Duration(seconds: 3), () {
//       if (!_userInteracting) _startAutoScroll();
//     });
//   }
//
//   @override
//   void dispose() {
//     _autoScrollTimer?.cancel();
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return VisibilityDetector(
//       key: const Key('clips-rail-widget'),
//       onVisibilityChanged: (info) {
//         print("............clips-rail-widget.....${info.visibleBounds}");
//         print("............clips-rail-widget.....${info.visibleFraction}");
//         print("............clips-rail-widget.....${info.size}");
//         if (info.visibleFraction == 1.0) {
//           setState(() => _isVisible = true);
//         } else {
//           setState(() => _isVisible = false);
//         }
//       },
//       child: SizedBox(
//         height: 280,
//         child: NotificationListener<ScrollNotification>(
//           onNotification: (notification) {
//             if (notification is ScrollStartNotification) {
//               _onUserScrollStart();
//             } else if (notification is ScrollEndNotification) {
//               _onUserScrollEnd();
//             }
//             return false;
//           },
//           child: ListView.builder(
//             controller: _scrollController,
//             scrollDirection: Axis.horizontal,
//             itemCount: clips.length + 1,
//             // +1 for CTA card
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             itemBuilder: (context, index) {
//               if (index == clips.length) {
//                 return _buildCTA();
//               }
//               return ClipCard(
//                 clip: clips[index],
//                 isActive: index == currentIndex && _isVisible,
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCTA() {
//     return Container(
//       width: 200,
//       margin: const EdgeInsets.only(right: 12, top: 16, bottom: 16),
//       child: ElevatedButton(
//         onPressed: () => print("Go to full Clips"),
//         style: ElevatedButton.styleFrom(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           padding: const EdgeInsets.all(16),
//         ),
//         child: const Text("View All Clips"),
//       ),
//     );
//   }
// }
//
// class ClipCard extends StatefulWidget {
//   final ClipModel clip;
//   final bool isActive;
//
//   const ClipCard({super.key, required this.clip, required this.isActive});
//
//   @override
//   State<ClipCard> createState() => _ClipCardState();
// }
//
// class _ClipCardState extends State<ClipCard> {
//   VideoPlayerController? _controller;
//   bool _loadFailed = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//
//     print("..........active....clips-rail-widget...${widget.isActive}");
//     _controller =
//         VideoPlayerController.networkUrl(Uri.parse(widget.clip.previewUrl))
//           ..setVolume(0)
//           ..setLooping(true)
//           ..initialize().then((_) {
//             if (mounted) setState(() {});
//             if (widget.isActive) {
//               _controller?.play();
//             }
//           }).catchError((_) {
//             setState(() => _loadFailed = true);
//           });
//
//     // @override
//     // void initState() {
//     //   super.initState();
//     //   _controller = widget.clip.map((clip) {
//     //     final controller = VideoPlayerController.networkUrl(Uri.parse(clip.previewUrl));
//     //     controller.initialize().then((_) {
//     //       setState(() {}); // refresh widget after init
//     //       if (clip.indexOf(clip) == 0) {
//     //         // ✅ autoplay the very first one
//     //         controller.setLooping(true);
//     //         controller.setVolume(0);
//     //         controller.play();
//     //       }
//     //     });
//     //     return controller;
//     //   }).toList();
//   }
//
//   @override
//   void didUpdateWidget(covariant ClipCard oldWidget) {
//     super.didUpdateWidget(oldWidget);
//
//     if (widget.isActive) {
//       _controller?.play();
//     } else {
//       _controller?.pause();
//     }
//   }
//
//   @override
//   void dispose() {
//     _controller?.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 200,
//       margin: const EdgeInsets.only(right: 12, top: 16, bottom: 16),
//       child: Card(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         clipBehavior: Clip.antiAlias,
//         child: Stack(
//           children: [
//             if (_loadFailed ||
//                 _controller == null ||
//                 !_controller!.value.isInitialized)
//               Image.network(
//                 widget.clip.thumbnailUrl,
//                 fit: BoxFit.cover,
//                 width: double.infinity,
//                 height: double.infinity,
//               )
//             else
//               VideoPlayer(_controller!),
//             Positioned(
//               bottom: 8,
//               left: 8,
//               right: 8,
//               child: Text(
//                 widget.clip.title,
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   shadows: [Shadow(blurRadius: 4, color: Colors.black)],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'dart:math';
import 'package:daiv/module/home_clip_screen/presentation/bloc/home_clip_bloc.dart';
import 'package:daiv/module/home_screen/data/home_screen_reel.dart';
import 'package:daiv/module/main_tab/presentation/argument/main_tab_argument.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

//
// class ClipModel {
//   final String id;
//   final String title;
//   final String thumbnailUrl;
//   final String previewUrl;
//
//   ClipModel({
//     required this.id,
//     required this.title,
//     required this.thumbnailUrl,
//     required this.previewUrl,
//   });
// }
//
// class ClipsRailWidget extends StatefulWidget {
//   const ClipsRailWidget({super.key});
//
//   @override
//   State<ClipsRailWidget> createState() => _ClipsRailWidgetState();
// }
//
// class _ClipsRailWidgetState extends State<ClipsRailWidget> {
//   final ScrollController _scrollController = ScrollController();
//   Timer? _autoScrollTimer;
//   bool _userInteracting = false;
//   bool _isVisible = false;
//
//   final List<ClipModel> clips = List.generate(10, (i) {
//     return ClipModel(
//       id: "$i",
//       title: "Clip #$i",
//       thumbnailUrl: "https://picsum.photos/id/${i + 10}/300/500",
//       previewUrl:
//           "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
//     );
//   });
//
//   int currentIndex = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     _startAutoScroll();
//   }
//
//   void _startAutoScroll() {
//     _autoScrollTimer?.cancel();
//     _autoScrollTimer = Timer.periodic(const Duration(seconds: 10), (_) {
//       if (!_userInteracting && _scrollController.hasClients) {
//         setState(() {
//           currentIndex = (currentIndex + 1) % (clips.length + 1);
//         });
//         _scrollController.animateTo(
//           currentIndex * 220.0, // card width + spacing
//           duration: const Duration(milliseconds: 500),
//           curve: Curves.easeInOut,
//         );
//       }
//     });
//   }
//
//   void _onUserScrollStart() {
//     _autoScrollTimer?.cancel();
//     _userInteracting = true;
//   }
//
//   void _onUserScrollEnd() {
//     _userInteracting = false;
//
//     // Figure out the current index after user scroll
//     if (_scrollController.hasClients) {
//       final pos = _scrollController.offset / 220.0;
//       setState(() {
//         currentIndex = pos.round().clamp(0, clips.length);
//       });
//     }
//
//     Future.delayed(const Duration(seconds: 3), () {
//       if (!_userInteracting) _startAutoScroll();
//     });
//   }
//
//   @override
//   void dispose() {
//     _autoScrollTimer?.cancel();
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return VisibilityDetector(
//       key: const Key('clips-rail-widget'),
//       onVisibilityChanged: (info) {
//         setState(() => _isVisible = info.visibleFraction > 0.5);
//       },
//       child: SizedBox(
//         height: 280,
//         child: NotificationListener<ScrollNotification>(
//           onNotification: (notification) {
//             if (notification is ScrollStartNotification) {
//               _onUserScrollStart();
//             } else if (notification is ScrollEndNotification) {
//               _onUserScrollEnd();
//             }
//             return false;
//           },
//           child: ListView.builder(
//             controller: _scrollController,
//             scrollDirection: Axis.horizontal,
//             itemCount: clips.length + 1,
//             // +1 for CTA card
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             itemBuilder: (context, index) {
//               if (index == clips.length) {
//                 return _buildCTA();
//               }
//               return ClipCard(
//                 clip: clips[index],
//                 isActive: (index == currentIndex) && (_isVisible),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCTA() {
//     return Container(
//       width: 200,
//       margin: const EdgeInsets.only(right: 12, top: 16, bottom: 16),
//       child: ElevatedButton(
//         onPressed: () => print("Go to full Clips"),
//         style: ElevatedButton.styleFrom(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           padding: const EdgeInsets.all(16),
//         ),
//         child: const Text("View All Clips"),
//       ),
//     );
//   }
// }
//
// class ClipCard extends StatefulWidget {
//   final ClipModel clip;
//   final bool isActive;
//
//   const ClipCard({super.key, required this.clip, required this.isActive});
//
//   @override
//   State<ClipCard> createState() => _ClipCardState();
// }
//
// class _ClipCardState extends State<ClipCard> {
//   VideoPlayerController? _controller;
//   bool _loadFailed = false;
//   bool _initialized = false;
//
//   @override
//   void initState() {
//     super.initState();
//     // REMOVE THIS:
//     // _controller = VideoPlayerController.networkUrl(Uri.parse(widget.clip.previewUrl))...
//   }
//
//   @override
//   void didUpdateWidget(covariant ClipCard oldWidget) {
//     super.didUpdateWidget(oldWidget);
//
//     if (widget.isActive && !_initialized) {
//       _controller =
//           VideoPlayerController.networkUrl(Uri.parse(widget.clip.previewUrl))
//             ..setVolume(0)
//             ..setLooping(true)
//             ..initialize().then((_) {
//               if (mounted) {
//                 setState(() {
//                   _initialized = true;
//                 });
//                 _controller?.play();
//               }
//             }).catchError((_) {
//               setState(() => _loadFailed = true);
//             });
//     } else if (_initialized && !widget.isActive) {
//       _controller?.pause();
//     } else if (_initialized && widget.isActive) {
//       _controller?.play();
//     }
//   }
//
//   // @override
//   // void didUpdateWidget(covariant ClipCard oldWidget) {
//   //   super.didUpdateWidget(oldWidget);
//   //
//   //   if (widget.isActive) {
//   //     _controller?.play();
//   //   } else {
//   //     _controller?.pause();
//   //   }
//   // }
//
//   @override
//   void dispose() {
//     _controller?.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     print("..object....._initialized....${_initialized}");
//     return Container(
//       width: 200,
//       margin: const EdgeInsets.only(right: 12, top: 16, bottom: 16),
//       child: Card(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         clipBehavior: Clip.antiAlias,
//         child: Stack(
//           children: [
//             if (_loadFailed || _controller == null || !_initialized)
//               // if (_loadFailed ||
//               //     _controller == null ||
//               //     !_controller!.value.isInitialized)
//               Image.network(
//                 widget.clip.thumbnailUrl,
//                 fit: BoxFit.cover,
//                 width: double.infinity,
//                 height: double.infinity,
//               )
//             else
//               VideoPlayer(_controller!),
//             Positioned(
//               bottom: 8,
//               left: 8,
//               right: 8,
//               child: Text(
//                 widget.clip.title,
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   shadows: [Shadow(blurRadius: 4, color: Colors.black)],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:daiv/utils/constants/assets_path.dart';

class ClipModel {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String previewUrl;

  ClipModel({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.previewUrl,
  });
}

// class ClipsRailWidget extends StatefulWidget {
//   final List<HomeScreeReelData> data;
//
//   const ClipsRailWidget({super.key, required this.data});
//
//   @override
//   State<ClipsRailWidget> createState() => _ClipsRailWidgetState();
// }
//
// class _ClipsRailWidgetState extends State<ClipsRailWidget> {
//   final ScrollController _scrollController = ScrollController();
//   Timer? _autoScrollTimer;
//   bool _userInteracting = false;
//   bool _isRailVisible = false;
//
//   // final List<ClipModel> clips = List.generate(
//   //   10,
//   //   (i) => ClipModel(
//   //     id: "$i",
//   //     title: "Clip #$i",
//   //     thumbnailUrl: "https://picsum.photos/id/${i + 10}/300/500",
//   //     previewUrl:
//   //         "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
//   //   ),
//   // );
//
//   int currentIndex = 0;
//   final Map<int, bool> _cardVisible = {}; // track per-card visibility
//
//   @override
//   void initState() {
//     super.initState();
//     // Auto-scroll will start only after rail is visible
//   }
//
//   void _startAutoScroll() {
//     _autoScrollTimer?.cancel();
//
//     if (!_isRailVisible) return;
//
//     _autoScrollTimer = Timer.periodic(const Duration(seconds: 10), (_) {
//       if (!_userInteracting && _scrollController.hasClients) {
//         double maxScroll = _scrollController.position.maxScrollExtent;
//         double current = _scrollController.offset;
//         double itemWidth = MediaQuery.of(context).size.width / 2.5;
//         double next = current + itemWidth;
//
//         int nextIndex = currentIndex + 1;
//
//         if (nextIndex == 9) {
//           _scrollController
//               .animateTo(
//             nextIndex * 220.0,
//             duration: const Duration(milliseconds: 500),
//             curve: Curves.easeInOut,
//           )
//               .then((_) {
//             // Immediately jump back to the first clip without animation
//             _scrollController.jumpTo(0);
//             setState(() => currentIndex = 0);
//           });
//         } else {
//           // Normal scroll
//           _scrollController.animateTo(
//             next - (nextIndex * 2),
//             duration: const Duration(milliseconds: 500),
//             curve: Curves.easeInOut,
//           );
//           setState(() => currentIndex = nextIndex);
//         }
//       }
//     });
//   }
//
//   // void _startAutoScroll() {
//   //   _autoScrollTimer?.cancel();
//   //
//   //   if (!_isRailVisible) return; // only start if rail visible
//   //
//   //   _autoScrollTimer = Timer.periodic(const Duration(seconds: 10), (_) {
//   //     if (!_userInteracting && _scrollController.hasClients) {
//   //       setState(() {
//   //         currentIndex = (currentIndex + 1) % clips.length;
//   //       });
//   //       _scrollController.animateTo(
//   //         currentIndex * 220.0,
//   //         duration: const Duration(milliseconds: 500),
//   //         curve: Curves.easeInOut,
//   //       );
//   //     }
//   //   });
//   // }
//
//   void _onUserScrollStart() {
//     _autoScrollTimer?.cancel();
//     _userInteracting = true;
//   }
//
//   void _onUserScrollEnd() {
//     _userInteracting = false;
//
//     if (_scrollController.hasClients) {
//       final pos = _scrollController.offset / 220.0;
//       setState(() {
//         currentIndex = pos.round().clamp(0, widget.data.length - 1);
//       });
//     }
//
//     Future.delayed(const Duration(seconds: 3), () {
//       if (!_userInteracting) _startAutoScroll();
//     });
//   }
//
//   @override
//   void dispose() {
//     _autoScrollTimer?.cancel();
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return VisibilityDetector(
//       key: const Key('clips-rail-widget'),
//       onVisibilityChanged: (info) {
//         final visible = info.visibleFraction > 0.5;
//         if (mounted) {
//           setState(() {
//             _isRailVisible = visible;
//           });
//
//           if (_isRailVisible && !_userInteracting) {
//             _startAutoScroll();
//           } else {
//             _autoScrollTimer?.cancel();
//           }
//         }
//       },
//       child: Container(
//         margin: EdgeInsets.zero,
//         padding: EdgeInsets.zero,
//         height: 250,
//         child: NotificationListener<ScrollNotification>(
//           onNotification: (notification) {
//             if (notification is ScrollStartNotification) _onUserScrollStart();
//             if (notification is ScrollEndNotification) _onUserScrollEnd();
//             return false;
//           },
//           child: ListView.builder(
//             controller: _scrollController,
//             scrollDirection: Axis.horizontal,
//             itemCount: widget.data.length + 1,
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             itemBuilder: (context, index) {
//               if (index == widget.data.length) return _buildCTA();
//
//               return VisibilityDetector(
//                 key: Key('clip-${widget.data[index].id}'),
//
//                 onVisibilityChanged: (info) {
//                   final visible = info.visibleFraction > 0.5;
//
//                   if (!mounted) return; // prevent after-dispose crash
//
//                   setState(() {
//                     _cardVisible[index] = visible;
//                   });
//                 },
//                 // onVisibilityChanged: (info) {
//                 //   final visible = info.visibleFraction > 0.5;
//                 //   setState(() {
//                 //     _cardVisible[index] = visible;
//                 //   });
//                 // },
//                 child: ClipCard(
//                   clip: widget.data[index],
//                   isActive: index == currentIndex,
//                   isVisible: true,
//                   // _cardVisible[index] ?? false,
//                   onTap: () {},
//                   isLiked: widget.data[index].isLiked ?? false,
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCTA() {
//     return Container(
//       width: 165.w,
//       margin: const EdgeInsets.only(right: 12, bottom: 16),
//       child: ElevatedButton(
//         onPressed: () => context.push(Routes.mainTab, extra: 2),
//         style: ElevatedButton.styleFrom(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           padding: const EdgeInsets.all(16),
//         ),
//         child: const Text("View All Clips"),
//       ),
//     );
//   }
// }
//
// class ClipCard extends StatefulWidget {
//   final HomeScreeReelData clip;
//   final bool isActive;
//   final bool isVisible;
//   final VoidCallback onTap;
//   final bool isLiked;
//
//   const ClipCard(
//       {super.key,
//       required this.clip,
//       required this.isActive,
//       required this.isVisible,
//       required this.onTap,
//       required this.isLiked});
//
//   @override
//   State<ClipCard> createState() => _ClipCardState();
// }
//
// class _ClipCardState extends State<ClipCard> {
//   VideoPlayerController? _controller;
//   bool _loadFailed = false;
//   bool _initialized = false;
//   bool isLiked = false;
//
//   @override
//   void initState() {
//     isLiked = widget.isLiked;
//     super.initState();
//   }
//
//   @override
//   void didUpdateWidget(covariant ClipCard oldWidget) {
//     super.didUpdateWidget(oldWidget);
//
//     if (_controller == null && widget.isVisible) {
//       // Initialize only once
//       _controller = VideoPlayerController.networkUrl(
//           Uri.parse(widget.clip.videoUrl ?? ""))
//         ..setLooping(true)
//         ..setVolume(0)
//         ..initialize().then((_) {
//           if (mounted) {
//             setState(() {
//               _initialized = true;
//             });
//             if (widget.isActive && widget.isVisible) {
//               _controller?.play();
//             }
//           }
//         }).catchError((_) {
//           setState(() => _loadFailed = true);
//         });
//     }
//
//     // Play/pause safely after initialization
//     if (_initialized) {
//       if (widget.isActive && widget.isVisible) {
//         _controller?.play();
//       } else {
//         _controller?.pause();
//       }
//     }
//   }
//
//   @override
//   void dispose() {
//     _controller?.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () => context.push(
//         Routes.mainTab,
//         extra: MainTabArgument(index: 2, url: widget.clip.videoUrl ?? ""),
//       ),
//       child: Container(
//         width: 170.w,
//         margin: const EdgeInsets.only(right: 1, top: 0, bottom: 16),
//         child: Card(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           clipBehavior: Clip.antiAlias,
//           child: Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Stack(
//               children: [
//                 if (_loadFailed)
//                   const Center(
//                       child: Icon(Icons.error, color: Colors.red, size: 50))
//                 else if (!_initialized)
//                   Image.network(
//                     widget.clip.thumbnatilUrl ?? "",
//                     fit: BoxFit.cover,
//                     width: double.infinity,
//                     height: double.infinity,
//                   )
//                 else
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(12),
//                     child: VideoPlayer(_controller!),
//                   ),
//                 Positioned(
//                   top: 6,
//                   right: 0,
//                   child: GestureDetector(
//                     onTap: () {
//                       widget.onTap();
//                       setState(() {
//                         isLiked = !isLiked;
//                       });
//                     },
//                     child: SizedBox(
//                         height: 35,
//                         width: 35,
//                         child: isLiked
//                             ? Image.asset(AssetsPath.clipLikeIcon
//                                 // AssetsPath.clipUnLikeIcon,
//                                 )
//                             : Image.asset(
//                                 AssetsPath.clipUnLikeIcon,
//                               )
//                         // : Lottie.asset(
//                         //     GifPath.clipFavAnimation,
//                         //     repeat: false,
//                         //     onLoaded: (composition) {
//                         //       Future.delayed(composition.duration, () {
//                         //         if (mounted) {
//                         //           setState(() {
//                         //             // isAnimationCompleted = true;
//                         //           });
//                         //         }
//                         //       });
//                         //     },
//                         //   ),
//                         ),
//                   ),
//                 ),
//                 Positioned(
//                   bottom: 8,
//                   left: 8,
//                   right: 8,
//                   child: Row(
//                     children: [
//                       const CircleAvatar(
//                         backgroundImage: AssetImage(AssetsPath.daivLogo),
//                         radius: 10,
//                       ),
//                       5.wGap,
//                       Text(
//                         widget.clip.title ?? "",
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.w600,
//                           fontSize: 10,
//                           shadows: [Shadow(blurRadius: 4, color: Colors.black)],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

//// its okay code
// class ClipsRailWidget extends StatefulWidget {
//   final List<HomeScreeReelData> data;
//
//   const ClipsRailWidget({super.key, required this.data});
//
//   @override
//   State<ClipsRailWidget> createState() => _ClipsRailWidgetState();
// }
//
// class _ClipsRailWidgetState extends State<ClipsRailWidget> {
//   final ScrollController _scrollController = ScrollController();
//   Timer? _autoScrollTimer;
//   bool _userInteracting = false;
//   bool _isRailVisible = false;
//
//   int currentIndex = 0;
//
//   // Map to store controllers for each clip
//   final Map<int, VideoPlayerController> _controllers = {};
//   final Map<int, bool> _cardVisible = {};
//
//   @override
//   void initState() {
//     super.initState();
//     _preloadFirstVideos(10); // preload first 10 videos
//   }
//
//   void _preloadFirstVideos(int count) {
//     final initCount = count.clamp(0, widget.data.length);
//
//     for (int i = 0; i < initCount; i++) {
//       _initializeController(i);
//     }
//   }
//
//   void _initializeController(int index) {
//     if (_controllers.containsKey(index)) return;
//
//     final clip = widget.data[index];
//     final controller =
//         VideoPlayerController.networkUrl(Uri.parse(clip.videoUrl ?? ""))
//           ..setLooping(false)
//           ..setVolume(0);
//
//     controller.initialize().then((_) {
//       if (!mounted) return;
//       setState(() {}); // refresh UI
//       if (index == currentIndex) controller.play();
//     }).catchError((e) {
//       debugPrint("Failed to init video $index: $e");
//     });
//
//     _controllers[index] = controller;
//   }
//
//   void _startAutoScroll() {
//     _autoScrollTimer?.cancel();
//     if (!_isRailVisible) return;
//
//     _autoScrollTimer = Timer.periodic(const Duration(seconds: 10), (_) {
//       print("....10...insideVideoPlayerCAlled");
//       print("....10...insideVideoPlayerCAlled");
//       print("....10...insideVideoPlayerCAlled");
//       print("....10...insideVideoPlayerCAlled");
//       if (!_userInteracting && _scrollController.hasClients) {
//         int nextIndex = currentIndex + 1;
//
//         if (nextIndex >= widget.data.length) {
//           nextIndex = 0;
//         }
//         _updateActiveVideo(nextIndex);
//
//         _scrollController.animateTo(
//           nextIndex * 160.0,
//           duration: const Duration(milliseconds: 500),
//           curve: Curves.easeInOut,
//         );
//       }
//     });
//   }
//
//   Timer? _playbackTimer;
//
//   void _updateActiveVideo(int newIndex) {
//     if (newIndex == currentIndex) return;
//
//     // Stop current video
//     _controllers[currentIndex]?.pause();
//     _playbackTimer?.cancel();
//
//     currentIndex = newIndex;
//
//     // Preload neighbors
//     for (int i = currentIndex - 1; i <= currentIndex + 1; i++) {
//       if (i >= 0 && i < widget.data.length) {
//         _initializeController(i);
//       }
//     }
//
//     final controller = _controllers[currentIndex];
//     if (controller != null && controller.value.isInitialized) {
//       controller.play();
//
//       // 🔥 Auto move after 10 seconds
//       _playbackTimer = Timer(const Duration(seconds: 8), () {
//         print(".......insideVideoPlayerCAlled");
//         print(".......insideVideoPlayerCAlled");
//         print(".......insideVideoPlayerCAlled");
//         print(".......insideVideoPlayerCAlled");
//         print(".......insideVideoPlayerCAlled");
//         if (!mounted) return;
//
//         final nextIndex = currentIndex + 1;
//         if (nextIndex < widget.data.length) {
//           _scrollController.animateTo(
//             nextIndex * 160,
//             duration: const Duration(milliseconds: 400),
//             curve: Curves.easeInOut,
//           );
//         }
//       });
//     }
//
//     setState(() {});
//   }
//
//   @override
//   void dispose() {
//     _playbackTimer?.cancel();
//     for (var ctrl in _controllers.values) {
//       ctrl.dispose();
//     }
//     super.dispose();
//   }
//
//   // void _updateActiveVideo(int newIndex) {
//   //   // Pause all other controllers
//   //   _controllers.forEach((key, controller) {
//   //     if (controller.value.isPlaying) controller.pause();
//   //   });
//   //
//   //   // Update currentIndex
//   //   currentIndex = newIndex;
//   //
//   //   // Preload this index + neighbors
//   //   for (int i = (currentIndex - 2); i <= (currentIndex + 2); i++) {
//   //     if (i >= 0 && i < widget.data.length) {
//   //       _initializeController(i);
//   //     }
//   //   }
//   //
//   //   // Play only the current one
//   //   final currentController = _controllers[currentIndex];
//   //   if (currentController != null && currentController.value.isInitialized) {
//   //     currentController.play();
//   //   }
//   //
//   //   setState(() {});
//   // }
//
//   void _onUserScrollStart() {
//     _autoScrollTimer?.cancel();
//     _userInteracting = true;
//   }
//
//   void _onUserScrollEnd() {
//     _userInteracting = false;
//
//     if (_scrollController.hasClients) {
//       final pos = _scrollController.offset / 220.0;
//       final newIndex = pos.round().clamp(0, widget.data.length - 1);
//       _updateActiveVideo(newIndex);
//     }
//
//     Future.delayed(const Duration(seconds: 3), () {
//       if (!_userInteracting) _startAutoScroll();
//     });
//   }
//
//   // @override
//   // void dispose() {
//   //   _autoScrollTimer?.cancel();
//   //   _scrollController.dispose();
//   //   _controllers.forEach((key, value) => value.dispose());
//   //   super.dispose();
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//     return VisibilityDetector(
//       key: const Key('clips-rail-widget'),
//       onVisibilityChanged: (info) {
//         final visible = info.visibleFraction > 0.5;
//         if (!mounted) return;
//
//         setState(() {
//           _isRailVisible = visible;
//         });
//
//         if (_isRailVisible && !_userInteracting) {
//           _startAutoScroll();
//         } else {
//           _autoScrollTimer?.cancel();
//         }
//       },
//       child: Container(
//         height: 250,
//         child: NotificationListener<ScrollNotification>(
//           onNotification: (notification) {
//             if (notification is ScrollStartNotification) _onUserScrollStart();
//             if (notification is ScrollEndNotification) _onUserScrollEnd();
//             return false;
//           },
//           child: ListView.builder(
//             controller: _scrollController,
//             scrollDirection: Axis.horizontal,
//             itemCount: widget.data.length + 1,
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             itemBuilder: (context, index) {
//               if (index == widget.data.length) return _buildCTA();
//
//               _initializeController(index); // ensure controller initialized
//
//               return VisibilityDetector(
//                 key: Key('clip-${widget.data[index].id}'),
//                 onVisibilityChanged: (info) {
//                   final visible = info.visibleFraction > 0.5;
//                   if (!mounted) return;
//                   setState(() {
//                     _cardVisible[index] = visible;
//                   });
//                 },
//                 child: ClipCard(
//                   clip: widget.data[index],
//                   isActive: index == currentIndex,
//                   controller: _controllers[index],
//                   isVisible: _cardVisible[index] ?? false,
//                   onTap: () {},
//                   isLiked: widget.data[index].isLiked ?? false,
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCTA() {
//     return Container(
//       width: 165.w,
//       margin: const EdgeInsets.only(right: 12, bottom: 16),
//       child: ElevatedButton(
//         onPressed: () => context.push(Routes.mainTab, extra: 2),
//         style: ElevatedButton.styleFrom(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           padding: const EdgeInsets.all(16),
//         ),
//         child: const Text("View All Clips"),
//       ),
//     );
//   }
// }
//
// class ClipCard extends StatefulWidget {
//   final HomeScreeReelData clip;
//   final bool isActive;
//   final bool isVisible;
//   final VideoPlayerController? controller;
//   final VoidCallback onTap;
//   final bool isLiked;
//
//   const ClipCard({
//     super.key,
//     required this.clip,
//     required this.isActive,
//     required this.isVisible,
//     this.controller,
//     required this.onTap,
//     required this.isLiked,
//   });
//
//   @override
//   State<ClipCard> createState() => _ClipCardState();
// }
//
// class _ClipCardState extends State<ClipCard> {
//   bool _loadFailed = false;
//   bool isLiked = false;
//
//   @override
//   void initState() {
//     super.initState();
//     isLiked = widget.isLiked;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = widget.controller;
//
//     return GestureDetector(
//       onTap: widget.onTap,
//       child: Container(
//         width: 170.w,
//         margin: const EdgeInsets.only(right: 1, bottom: 16),
//         child: Card(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           clipBehavior: Clip.antiAlias,
//           child: Stack(
//             children: [
//               if (controller == null || !controller.value.isInitialized)
//                 Image.network(
//                   widget.clip.thumbnatilUrl ?? "",
//                   fit: BoxFit.cover,
//                   width: double.infinity,
//                   height: double.infinity,
//                 )
//               else
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(12),
//                   child: VideoPlayer(controller),
//                 ),
//               Positioned(
//                 top: 6,
//                 right: 0,
//                 child: GestureDetector(
//                   onTap: () {
//                     setState(() => isLiked = !isLiked);
//                   },
//                   child: SizedBox(
//                     height: 35,
//                     width: 35,
//                     child: isLiked
//                         ? Image.asset(AssetsPath.clipLikeIcon)
//                         : Image.asset(AssetsPath.clipUnLikeIcon),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 bottom: 8,
//                 left: 8,
//                 right: 8,
//                 child: Row(
//                   children: [
//                     const CircleAvatar(
//                       backgroundImage: AssetImage(AssetsPath.daivLogo),
//                       radius: 10,
//                     ),
//                     5.wGap,
//                     Text(
//                       widget.clip.title ?? "",
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 10,
//                         shadows: [Shadow(blurRadius: 4, color: Colors.black)],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class ClipsRailWidget extends StatefulWidget {
//   final List<HomeScreeReelData> data;
//
//   const ClipsRailWidget({super.key, required this.data});
//
//   @override
//   State<ClipsRailWidget> createState() => _ClipsRailWidgetState();
// }
//
// class _ClipsRailWidgetState extends State<ClipsRailWidget> {
//   final ScrollController _scrollController = ScrollController();
//   Timer? _autoScrollTimer;
//   Timer? _playbackTimer;
//   bool _userInteracting = false;
//   bool _isRailVisible = false;
//
//   int currentIndex = 0;
//
//   final Map<int, VideoPlayerController> _controllers = {};
//   final Map<int, bool> _cardVisible = {};
//
//   @override
//   void initState() {
//     super.initState();
//     _preloadFirstVideos(10);
//   }
//
//   void _preloadFirstVideos(int count) {
//     final initCount = count.clamp(0, widget.data.length);
//     for (int i = 0; i < initCount; i++) {
//       _initializeController(i);
//     }
//   }
//
//   void _initializeController(int index) {
//     if (_controllers.containsKey(index)) return;
//
//     final clip = widget.data[index];
//     final controller =
//         VideoPlayerController.networkUrl(Uri.parse(clip.videoUrl ?? ""))
//           ..setLooping(true)
//           ..setVolume(0);
//
//     controller.initialize().then((_) {
//       if (!mounted) return;
//       setState(() {});
//       if (index == currentIndex) _playOnly(index);
//     }).catchError((e) {
//       debugPrint("Failed to init video $index: $e");
//     });
//
//     _controllers[index] = controller;
//   }
//
//   void _playOnly(int index) {
//     // pause all others
//     _controllers.forEach((key, ctrl) {
//       if (key != index && ctrl.value.isPlaying) ctrl.pause();
//     });
//
//     final ctrl = _controllers[index];
//     if (ctrl != null && ctrl.value.isInitialized) {
//       ctrl.play();
//     }
//   }
//
//   void _updateActiveVideo(int newIndex) {
//     if (!mounted) return;
//     if (newIndex == currentIndex) return;
//
//     // Pause ALL controllers first
//     _controllers.forEach((key, controller) {
//       if (controller.value.isPlaying) controller.pause();
//     });
//
//     _playbackTimer?.cancel();
//     currentIndex = newIndex;
//
//     // Preload neighbors (so next scroll is smooth)
//     for (int i = currentIndex - 1; i <= currentIndex + 1; i++) {
//       if (i >= 0 && i < widget.data.length) {
//         _initializeController(i);
//       }
//     }
//
//     final controller = _controllers[currentIndex];
//     if (controller != null && controller.value.isInitialized) {
//       controller.play();
//
//       // Stop playback after 10s, then move forward
//       _playbackTimer = Timer(const Duration(seconds: 8), () {
//         if (!mounted) return;
//
//         int nextIndex = currentIndex + 1;
//         if (nextIndex >= widget.data.length) {
//           nextIndex = 0; // loop back
//         }
//
//         _scrollController.animateTo(
//           nextIndex * 160.0,
//           duration: const Duration(milliseconds: 500),
//           curve: Curves.easeInOut,
//         );
//
//         _updateActiveVideo(nextIndex); // 🔥 force update
//       });
//     }
//
//     setState(() {});
//   }
//
//   void _startAutoScroll() {
//     _autoScrollTimer?.cancel();
//     if (!_isRailVisible) return;
//
//     _autoScrollTimer = Timer.periodic(const Duration(seconds: 12), (_) {
//       if (!_userInteracting && _scrollController.hasClients) {
//         final nextIndex = (currentIndex + 1) % widget.data.length;
//         _scrollController.animateTo(
//           nextIndex * 160.0,
//           duration: const Duration(milliseconds: 500),
//           curve: Curves.easeInOut,
//         );
//         _updateActiveVideo(nextIndex);
//       }
//     });
//   }
//
//   void _onUserScrollStart() {
//     _autoScrollTimer?.cancel();
//     _userInteracting = true;
//   }
//
//   void _onUserScrollEnd() {
//     _userInteracting = false;
//
//     if (_scrollController.hasClients) {
//       final pos = _scrollController.offset / 220.0;
//       final newIndex = pos.round().clamp(0, widget.data.length - 1);
//       _updateActiveVideo(newIndex);
//     }
//
//     Future.delayed(const Duration(seconds: 3), () {
//       if (!_userInteracting) _startAutoScroll();
//     });
//   }
//
//   @override
//   void dispose() {
//     _autoScrollTimer?.cancel();
//     _playbackTimer?.cancel();
//     _scrollController.dispose();
//     for (var ctrl in _controllers.values) {
//       ctrl.dispose();
//     }
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return VisibilityDetector(
//       key: const Key('clips-rail-widget'),
//       onVisibilityChanged: (info) {
//         final visible = info.visibleFraction > 0.5;
//         if (!mounted) return;
//
//         setState(() {
//           _isRailVisible = visible;
//         });
//
//         if (_isRailVisible && !_userInteracting) {
//           _startAutoScroll();
//         } else {
//           _autoScrollTimer?.cancel();
//         }
//       },
//       child: SizedBox(
//         height: 250,
//         child: NotificationListener<ScrollNotification>(
//           onNotification: (notification) {
//             if (notification is ScrollStartNotification) _onUserScrollStart();
//             if (notification is ScrollEndNotification) _onUserScrollEnd();
//             return false;
//           },
//           child: ListView.builder(
//             controller: _scrollController,
//             scrollDirection: Axis.horizontal,
//             itemCount: widget.data.length + 1,
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             itemBuilder: (context, index) {
//               if (index == widget.data.length) return _buildCTA();
//
//               _initializeController(index);
//
//               return ClipCard(
//                 clip: widget.data[index],
//                 isActive: index == currentIndex,
//                 controller: _controllers[index],
//                 isVisible: _cardVisible[index] ?? false,
//                 onTap: () {},
//                 isLiked: widget.data[index].isLiked ?? false,
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCTA() {
//     return Container(
//       width: 165.w,
//       margin: const EdgeInsets.only(right: 12, bottom: 16),
//       child: ElevatedButton(
//         onPressed: () => context.push(Routes.mainTab, extra: 2),
//         style: ElevatedButton.styleFrom(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           padding: const EdgeInsets.all(16),
//         ),
//         child: const Text("View All Clips"),
//       ),
//     );
//   }
// }
//
// class ClipCard extends StatefulWidget {
//   final HomeScreeReelData clip;
//   final bool isActive;
//   final bool isVisible;
//   final VideoPlayerController? controller;
//   final VoidCallback onTap;
//   final bool isLiked;
//
//   const ClipCard({
//     super.key,
//     required this.clip,
//     required this.isActive,
//     required this.isVisible,
//     this.controller,
//     required this.onTap,
//     required this.isLiked,
//   });
//
//   @override
//   State<ClipCard> createState() => _ClipCardState();
// }
//
// class _ClipCardState extends State<ClipCard> {
//   bool isLiked = false;
//
//   @override
//   void initState() {
//     super.initState();
//     isLiked = widget.isLiked;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = widget.controller;
//
//     return GestureDetector(
//       onTap: widget.onTap,
//       child: Container(
//         width: 170.w,
//         margin: const EdgeInsets.only(right: 1, bottom: 16),
//         child: Card(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           clipBehavior: Clip.antiAlias,
//           child: Stack(
//             children: [
//               if (controller == null || !controller.value.isInitialized)
//                 Image.network(
//                   widget.clip.thumbnatilUrl ?? "",
//                   fit: BoxFit.cover,
//                   width: double.infinity,
//                   height: double.infinity,
//                 )
//               else
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(12),
//                   child: AspectRatio(
//                     aspectRatio: controller.value.aspectRatio > 0
//                         ? controller.value.aspectRatio
//                         : 9 / 16,
//                     child: VideoPlayer(controller),
//                   ),
//                 ),
//               Positioned(
//                 top: 6,
//                 right: 0,
//                 child: GestureDetector(
//                   onTap: () {
//                     setState(() => isLiked = !isLiked);
//                   },
//                   child: SizedBox(
//                     height: 35,
//                     width: 35,
//                     child: isLiked
//                         ? Image.asset(AssetsPath.clipLikeIcon)
//                         : Image.asset(AssetsPath.clipUnLikeIcon),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 bottom: 8,
//                 left: 8,
//                 right: 8,
//                 child: Row(
//                   children: [
//                     const CircleAvatar(
//                       backgroundImage: AssetImage(AssetsPath.daivLogo),
//                       radius: 10,
//                     ),
//                     5.wGap,
//                     Text(
//                       widget.clip.title ?? "",
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 10,
//                         shadows: [Shadow(blurRadius: 4, color: Colors.black)],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

//
// class HomeScreeReelData {
//   final String id;
//   final String title;
//   final String thumbnatilUrl;
//   final String? videoUrl;
//   final bool? isLiked;
//
//   HomeScreeReelData({
//     required this.id,
//     required this.title,
//     required this.thumbnatilUrl,
//     this.videoUrl,
//     this.isLiked,
//   });
// }

class ClipsRailWidget extends StatefulWidget {
  final List<HomeScreeReelData> data;
  final HomeClipBloc homeClipBloc;

  const ClipsRailWidget(
      {super.key, required this.data, required this.homeClipBloc});

  @override
  State<ClipsRailWidget> createState() => _ClipsRailWidgetState();
}

class _ClipsRailWidgetState extends State<ClipsRailWidget> {
  final ScrollController _scrollController = ScrollController();
  final Map<int, VideoPlayerController> _controllers = {};
  final Map<int, bool> _cardVisible = {};
  Timer? _autoScrollTimer;
  Timer? _playbackTimer;

  bool _userInteracting = false;
  bool _isRailVisible = false;

  int currentIndex = 0;
  late List<int> _shuffledIndexes;

  @override
  void initState() {
    super.initState();
    _shuffledIndexes = List.generate(min(10, widget.data.length), (i) => i);
    _shuffledIndexes.shuffle();
    _preloadInitialVideos();
  }

  void _preloadInitialVideos() {
    for (var i in _shuffledIndexes) {
      _initializeController(i);
    }
  }

  void _initializeController(int index) {
    if (_controllers.containsKey(index)) return;

    final clip = widget.data[index];
    if (clip.videoUrl == null || clip.videoUrl!.isEmpty) return;

    final controller =
        VideoPlayerController.networkUrl(Uri.parse(clip.videoUrl!))
          ..setLooping(true)
          ..setVolume(0);

    controller.initialize().then((_) {
      if (!mounted) return;
      setState(() {}); // refresh UI
      if (index == currentIndex && !_userInteracting) {
        controller.play();
      }
    }).catchError((e) {
      debugPrint("Video failed to load at index $index: $e");
    });

    _controllers[index] = controller;
  }

  void _startAutoScroll() {
    _autoScrollTimer?.cancel();
    if (!_isRailVisible) return;

    _autoScrollTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      if (!_userInteracting && _scrollController.hasClients) {
        int nextIndex = (currentIndex + 1) % _shuffledIndexes.length;
        _scrollToIndex(nextIndex);
      }
    });
  }

  void _scrollToIndex(int nextIndex) {
    _updateActiveVideo(nextIndex);

    _scrollController.animateTo(
      nextIndex * 170.0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _updateActiveVideo(int newIndex) {
    if (!mounted) return;
    if (newIndex == currentIndex) return;

    // Pause all controllers
    _controllers.forEach((key, ctrl) {
      if (ctrl.value.isPlaying) ctrl.pause();
    });
    _playbackTimer?.cancel();

    currentIndex = newIndex;

    // Preload neighbors for smooth scroll
    for (int i = currentIndex - 1; i <= currentIndex + 1; i++) {
      if (i >= 0 && i < _shuffledIndexes.length) {
        _initializeController(_shuffledIndexes[i]);
      }
    }

    final controller = _controllers[_shuffledIndexes[currentIndex]];
    if (controller != null && controller.value.isInitialized) {
      controller.play();

      // Auto move after 10 seconds
      _playbackTimer = Timer(const Duration(seconds: 10), () {
        if (!mounted) return;
        int nextIndex = (currentIndex + 1) % _shuffledIndexes.length;
        _scrollToIndex(nextIndex);
      });
    }

    setState(() {});
  }

  void _onUserScrollStart() {
    _autoScrollTimer?.cancel();
    _userInteracting = true;
    _playbackTimer?.cancel();
  }

  void _onUserScrollEnd() {
    _userInteracting = false;
    if (_scrollController.hasClients) {
      final pos = _scrollController.offset / 170.0;
      int newIndex = pos.round().clamp(0, _shuffledIndexes.length - 1);
      _updateActiveVideo(newIndex);
    }

    Future.delayed(const Duration(seconds: 3), () {
      if (!_userInteracting) _startAutoScroll();
    });
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _playbackTimer?.cancel();
    _controllers.forEach((key, ctrl) => ctrl.dispose());
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('clips-rail-widget'),
      onVisibilityChanged: (info) {
        final visible = info.visibleFraction > 0.5;
        if (!mounted) return;

        _isRailVisible = visible;
        if (_isRailVisible && !_userInteracting) {
          _startAutoScroll();
        } else {
          _autoScrollTimer?.cancel();
        }
      },
      child: SizedBox(
        height: 260,
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is ScrollStartNotification) _onUserScrollStart();
            if (notification is ScrollEndNotification) _onUserScrollEnd();
            return false;
          },
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: _shuffledIndexes.length + 1,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemBuilder: (context, index) {
              if (index == _shuffledIndexes.length) return _buildCTA();

              final dataIndex = _shuffledIndexes[index];
              _initializeController(dataIndex);

              return VisibilityDetector(
                key: Key('clip-${widget.data[dataIndex].id}'),
                onVisibilityChanged: (info) {
                  final visible = info.visibleFraction > 0.5;
                  if (!mounted) return;
                  _cardVisible[dataIndex] = visible;
                  setState(() {});
                },
                child: ClipCard(
                  clip: widget.data[dataIndex],
                  controller: _controllers[dataIndex],
                  isActive: index == currentIndex,
                  isVisible: _cardVisible[dataIndex] ?? false,
                  onTap: () {
                    // Navigate to full clips viewer
                  },
                  isLiked: widget.data[dataIndex].isLiked ?? false,
                  homeClipBloc: widget.homeClipBloc,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildCTA() {
    return Container(
      width: 165,
      margin: const EdgeInsets.only(right: 12, bottom: 16),
      child: ElevatedButton(
        onPressed: () {
          // Navigate to full Clips viewer
        },
        style: ElevatedButton.styleFrom(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.all(16),
        ),
        child: const Text("View All Clips"),
      ),
    );
  }
}

class ClipCard extends StatefulWidget {
  final HomeScreeReelData clip;
  final bool isActive;
  final bool isVisible;
  final VideoPlayerController? controller;
  final VoidCallback onTap;
  final bool isLiked;
  final HomeClipBloc homeClipBloc;

  const ClipCard(
      {super.key,
      required this.clip,
      required this.isActive,
      required this.isVisible,
      this.controller,
      required this.onTap,
      required this.isLiked,
      required this.homeClipBloc});

  @override
  State<ClipCard> createState() => _ClipCardState();
}

class _ClipCardState extends State<ClipCard> {
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    isLiked = widget.isLiked;
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;

    return GestureDetector(
      onTap: () => context.push(Routes.mainTab,
          extra: MainTabArgument(
              index: 2,
              url: widget.clip.videoUrl ?? "",
              id: widget.clip.id,
              isLiked: isLiked,
              count: 222)),
      child: Container(
        width: 170.w,
        margin: const EdgeInsets.only(right: 1, bottom: 16),
        child: Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Stack(
              children: [
                if (controller == null || !controller.value.isInitialized)
                  Image.network(
                    widget.clip.thumbnatilUrl ?? "",
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  )
                else
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: VideoPlayer(controller),
                  ),
                Positioned(
                  top: 6,
                  right: 0,
                  child: GestureDetector(
                      onTap: () {
                        widget.homeClipBloc.add(InteractWithReelEvent(
                            reelId: widget.clip.id ?? 0, isLiked: !isLiked));
                        setState(() => isLiked = !isLiked);
                      },
                      child: Image.asset(
                        height: 35,
                        width: 35,
                        isLiked
                            ? AssetsPath.clipLikeIcon
                            : AssetsPath.clipUnLikeIcon,
                      )),
                ),
                Positioned(
                  bottom: 8,
                  left: 8,
                  right: 8,
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundImage: AssetImage(AssetsPath.daivLogo),
                        radius: 10,
                      ),
                      5.wGap,
                      const Text(
                        "Daiv",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                          shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                        ),
                      ),

                      // Text(
                      //   widget.clip.title ?? "",
                      //   maxLines: 1,
                      //   overflow: TextOverflow.ellipsis,
                      //   style: const TextStyle(
                      //     color: Colors.white,
                      //     fontWeight: FontWeight.w600,
                      //     fontSize: 10,
                      //     shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
