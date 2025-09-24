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

class ClipsRailWidget extends StatefulWidget {
  final List<HomeScreeReelData> data;

  const ClipsRailWidget({super.key, required this.data});

  @override
  State<ClipsRailWidget> createState() => _ClipsRailWidgetState();
}

class _ClipsRailWidgetState extends State<ClipsRailWidget> {
  final ScrollController _scrollController = ScrollController();
  Timer? _autoScrollTimer;
  bool _userInteracting = false;
  bool _isRailVisible = false;

  // final List<ClipModel> clips = List.generate(
  //   10,
  //   (i) => ClipModel(
  //     id: "$i",
  //     title: "Clip #$i",
  //     thumbnailUrl: "https://picsum.photos/id/${i + 10}/300/500",
  //     previewUrl:
  //         "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
  //   ),
  // );

  int currentIndex = 0;
  final Map<int, bool> _cardVisible = {}; // track per-card visibility

  @override
  void initState() {
    super.initState();
    // Auto-scroll will start only after rail is visible
  }

  void _startAutoScroll() {
    _autoScrollTimer?.cancel();

    if (!_isRailVisible) return;

    _autoScrollTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      if (!_userInteracting && _scrollController.hasClients) {
        double maxScroll = _scrollController.position.maxScrollExtent;
        double current = _scrollController.offset;
        double itemWidth = MediaQuery.of(context).size.width / 2.5;
        double next = current + itemWidth;

        int nextIndex = currentIndex + 1;

        if (nextIndex == 9) {
          _scrollController
              .animateTo(
            nextIndex * 220.0,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          )
              .then((_) {
            // Immediately jump back to the first clip without animation
            _scrollController.jumpTo(0);
            setState(() => currentIndex = 0);
          });
        } else {
          // Normal scroll
          _scrollController.animateTo(
            next - (nextIndex * 2),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
          setState(() => currentIndex = nextIndex);
        }
      }
    });
  }

  // void _startAutoScroll() {
  //   _autoScrollTimer?.cancel();
  //
  //   if (!_isRailVisible) return; // only start if rail visible
  //
  //   _autoScrollTimer = Timer.periodic(const Duration(seconds: 10), (_) {
  //     if (!_userInteracting && _scrollController.hasClients) {
  //       setState(() {
  //         currentIndex = (currentIndex + 1) % clips.length;
  //       });
  //       _scrollController.animateTo(
  //         currentIndex * 220.0,
  //         duration: const Duration(milliseconds: 500),
  //         curve: Curves.easeInOut,
  //       );
  //     }
  //   });
  // }

  void _onUserScrollStart() {
    _autoScrollTimer?.cancel();
    _userInteracting = true;
  }

  void _onUserScrollEnd() {
    _userInteracting = false;

    if (_scrollController.hasClients) {
      final pos = _scrollController.offset / 220.0;
      setState(() {
        currentIndex = pos.round().clamp(0, widget.data.length - 1);
      });
    }

    Future.delayed(const Duration(seconds: 3), () {
      if (!_userInteracting) _startAutoScroll();
    });
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('clips-rail-widget'),
      onVisibilityChanged: (info) {
        final visible = info.visibleFraction > 0.5;
        if (mounted) {
          setState(() {
            _isRailVisible = visible;
          });

          if (_isRailVisible && !_userInteracting) {
            _startAutoScroll();
          } else {
            _autoScrollTimer?.cancel();
          }
        }
      },
      child: Container(
        margin: EdgeInsets.zero,
        padding: EdgeInsets.zero,
        height: 250,
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is ScrollStartNotification) _onUserScrollStart();
            if (notification is ScrollEndNotification) _onUserScrollEnd();
            return false;
          },
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: widget.data.length + 1,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemBuilder: (context, index) {
              if (index == widget.data.length) return _buildCTA();

              return VisibilityDetector(
                key: Key('clip-${widget.data[index].id}'),

                onVisibilityChanged: (info) {
                  final visible = info.visibleFraction > 0.5;

                  if (!mounted) return; // prevent after-dispose crash

                  setState(() {
                    _cardVisible[index] = visible;
                  });
                },
                // onVisibilityChanged: (info) {
                //   final visible = info.visibleFraction > 0.5;
                //   setState(() {
                //     _cardVisible[index] = visible;
                //   });
                // },
                child: ClipCard(
                  clip: widget.data[index],
                  isActive: index == currentIndex,
                  isVisible: _cardVisible[index] ?? false,
                  onTap: () {},
                  isLiked: widget.data[index].isLiked ?? false,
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
      width: 165.w,
      margin: const EdgeInsets.only(right: 12, bottom: 16),
      child: ElevatedButton(
        onPressed: () => context.push(Routes.mainTab, extra: 2),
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
  final VoidCallback onTap;
  final bool isLiked;

  const ClipCard(
      {super.key,
      required this.clip,
      required this.isActive,
      required this.isVisible,
      required this.onTap,
      required this.isLiked});

  @override
  State<ClipCard> createState() => _ClipCardState();
}

class _ClipCardState extends State<ClipCard> {
  VideoPlayerController? _controller;
  bool _loadFailed = false;
  bool _initialized = false;
  bool isLiked = false;

  @override
  void initState() {
    isLiked = widget.isLiked;
    super.initState();
  }

  @override
  void didUpdateWidget(covariant ClipCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (_controller == null && widget.isVisible) {
      // Initialize only once
      _controller = VideoPlayerController.networkUrl(
          Uri.parse(widget.clip.videoUrl ?? ""))
        ..setLooping(true)
        ..setVolume(0)
        ..initialize().then((_) {
          if (mounted) {
            setState(() {
              _initialized = true;
            });
            if (widget.isActive && widget.isVisible) {
              _controller?.play();
            }
          }
        }).catchError((_) {
          setState(() => _loadFailed = true);
        });
    }

    // Play/pause safely after initialization
    if (_initialized) {
      if (widget.isActive && widget.isVisible) {
        _controller?.play();
      } else {
        _controller?.pause();
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(
        Routes.mainTab,
        extra: MainTabArgument(index: 2, url: widget.clip.videoUrl ?? ""),
      ),
      child: Container(
        width: 170.w,
        margin: const EdgeInsets.only(right: 1, top: 0, bottom: 16),
        child: Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              children: [
                if (_loadFailed)
                  const Center(
                      child: Icon(Icons.error, color: Colors.red, size: 50))
                else if (!_initialized)
                  Image.network(
                    widget.clip.thumbnatilUrl ?? "",
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  )
                else
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: VideoPlayer(_controller!),
                  ),
                Positioned(
                  top: 6,
                  right: 0,
                  child: GestureDetector(
                    onTap: () {
                      widget.onTap();
                      setState(() {
                        isLiked = !isLiked;
                      });
                    },
                    child: SizedBox(
                        height: 35,
                        width: 35,
                        child: isLiked
                            ? Image.asset(AssetsPath.clipLikeIcon
                                // AssetsPath.clipUnLikeIcon,
                                )
                            : Image.asset(
                                AssetsPath.clipUnLikeIcon,
                              )
                        // : Lottie.asset(
                        //     GifPath.clipFavAnimation,
                        //     repeat: false,
                        //     onLoaded: (composition) {
                        //       Future.delayed(composition.duration, () {
                        //         if (mounted) {
                        //           setState(() {
                        //             // isAnimationCompleted = true;
                        //           });
                        //         }
                        //       });
                        //     },
                        //   ),
                        ),
                  ),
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
                      Text(
                        widget.clip.title ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                          shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                        ),
                      ),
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
