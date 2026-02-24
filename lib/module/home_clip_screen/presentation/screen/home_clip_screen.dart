import 'dart:async';
import 'dart:math';
import 'package:daiv/module/home_clip_screen/presentation/bloc/home_clip_bloc.dart';
import 'package:daiv/module/home_screen/data/home_screen_reel.dart';
import 'package:daiv/module/main_tab/presentation/argument/main_tab_argument.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';
import 'package:daiv/utils/constants/assets_path.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';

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
  Timer? _autoScrollTimer;
  Timer? _playbackTimer;

  bool _userInteracting = false;

  int currentIndex = 0;
  late List<int> _shuffledIndexes;

  @override
  void initState() {
    super.initState();

    _shuffledIndexes = List.generate(min(10, widget.data.length), (i) => i);
    _shuffledIndexes.shuffle();

    // Preload neighbors
    _preloadInitialVideos();

    // Force first video to play correctly
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (_shuffledIndexes.isEmpty) return;

      final firstIndex = _shuffledIndexes[0];
      await _initializeController(firstIndex);

      final controller = _controllers[firstIndex];
      if (controller != null && controller.value.isInitialized) {
        await controller.play();
        debugPrint("▶️ First video playing at index $firstIndex");
      }

      currentIndex = 0;

      // Start auto-scroll only after first video is playing
      _playbackTimer = Timer(const Duration(seconds: 10), () {
        if (!mounted || _userInteracting) return;
        _scrollToIndex((currentIndex + 1) % _shuffledIndexes.length);
      });

      setState(() {});
    });
  }

  void _preloadInitialVideos() {
    if (_shuffledIndexes.isEmpty) return;
    _initializeController(_shuffledIndexes[0]);
    if (_shuffledIndexes.length > 1) {
      _initializeController(_shuffledIndexes[1]);
    }
  }

  Future<void> _initializeController(int index) async {
    if (_controllers.containsKey(index)) return;

    final clip = widget.data[index];
    if (clip.videoUrl == null || clip.videoUrl!.isEmpty) return;

    final controller =
        VideoPlayerController.networkUrl(Uri.parse(clip.videoUrl!))
          ..setLooping(true)
          ..setVolume(0);

    _controllers[index] = controller;

    try {
      await controller.initialize();
      debugPrint("INIT DONE: video at index $index");

      // Force play if this is the first video
      if (index == currentIndex) {
        await controller.play();
        debugPrint("▶️ First video playing at index $index");
      }

      if (mounted) setState(() {});
    } catch (e) {
      debugPrint("❌ Failed to init video at index $index: $e");
    }
  }

  Future<void> _updateActiveVideo(int newIndex) async {
    if (!mounted) return;
    if (_shuffledIndexes.isEmpty) return;

    newIndex = newIndex.clamp(0, _shuffledIndexes.length - 1);

    // Pause all controllers
    _controllers.forEach((key, ctrl) {
      if (ctrl.value.isPlaying) ctrl.pause();
    });

    currentIndex = newIndex;
    _playbackTimer?.cancel();

    final activeIndex = _shuffledIndexes[currentIndex];

    // Ensure controller is initialized before playing
    if (!_controllers.containsKey(activeIndex)) {
      await _initializeController(activeIndex);
    }

    final controller = _controllers[activeIndex];
    if (controller != null && controller.value.isInitialized) {
      if (!controller.value.isPlaying) {
        await controller.play();
        debugPrint("▶️ Playing video at index $activeIndex");
      }
    }

    // Preload neighbors
    for (int i = currentIndex - 1; i <= currentIndex + 1; i++) {
      if (i >= 0 && i < _shuffledIndexes.length && i != currentIndex) {
        _initializeController(_shuffledIndexes[i]);
      }
    }

    // Dispose faraway controllers to free up native player instances
    final keys = _controllers.keys.toList();
    for (final k in keys) {
      final indexInShuffled = _shuffledIndexes.indexOf(k);
      if (indexInShuffled != -1 &&
          (indexInShuffled < currentIndex - 2 ||
              indexInShuffled > currentIndex + 2)) {
        try {
          _controllers[k]?.dispose();
        } catch (_) {}
        _controllers.remove(k);
      }
    }

    // Auto-scroll to next video
    _playbackTimer = Timer(const Duration(seconds: 10), () {
      if (!mounted || _userInteracting) return;
      int nextIndex = (currentIndex + 1) % _shuffledIndexes.length;
      _scrollToIndex(nextIndex);
    });

    setState(() {});
  }

  void _scrollToIndex(int nextIndex) {
    if (!mounted || !_scrollController.hasClients) return;

    _updateActiveVideo(nextIndex);
    _scrollController.animateTo(
      nextIndex * 165.0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _onUserScrollStart() {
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
      if (!mounted) return;
      if (!_userInteracting && _scrollController.hasClients) {
        _autoScrollTimer ??= Timer.periodic(
          const Duration(seconds: 10),
          (_) {
            if (!mounted || !_scrollController.hasClients) return;
            _scrollToIndex((currentIndex + 1) % _shuffledIndexes.length);
          },
        );
      }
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
    return SizedBox(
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
          itemCount: _shuffledIndexes.length < 4 ? _shuffledIndexes.length : 5,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemBuilder: (context, index) {
            if (index > 3) return _buildCTA();

            final dataIndex = _shuffledIndexes[index];
            _initializeController(dataIndex);

            return ClipCard(
              clip: widget.data[dataIndex],
              controller: _controllers[dataIndex],
              isActive: index == currentIndex,
              onTap: () {
                context.push(Routes.mainTab,
                    extra: MainTabArgument(
                      index: 2,
                      url: widget.data[dataIndex].videoUrl ?? "",
                      id: widget.data[dataIndex].id,
                      isLiked: widget.data[dataIndex].isLiked ?? false,
                      count: widget.data[dataIndex].likeCount ?? 0,
                      bookId: widget.data[dataIndex].pujaId,
                    ));
              },
              isLiked: widget.data[dataIndex].isLiked ?? false,
              homeClipBloc: widget.homeClipBloc,
            );
          },
        ),
      ),
    );
  }

  Widget _buildCTA() {
    return Container(
      width: 165,
      margin: const EdgeInsets.only(right: 12, bottom: 22, top: 5),
      child: ElevatedButton(
        onPressed: () {
          context.push(Routes.mainTab, extra: MainTabArgument(index: 2));
        },
        style: ElevatedButton.styleFrom(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.all(16),
        ),
        child: const Text("See More..."),
      ),
    );
  }
}

class ClipCard extends StatefulWidget {
  final HomeScreeReelData clip;
  final VideoPlayerController? controller;
  final bool isActive;
  final VoidCallback onTap;
  final bool isLiked;
  final HomeClipBloc homeClipBloc;

  const ClipCard({
    super.key,
    required this.clip,
    required this.controller,
    required this.isActive,
    required this.onTap,
    required this.isLiked,
    required this.homeClipBloc,
  });

  @override
  State<ClipCard> createState() => _ClipCardState();
}

class _ClipCardState extends State<ClipCard> {
  late bool isLiked;

  @override
  void initState() {
    super.initState();
    isLiked = widget.isLiked;
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: 170.w,
        margin: const EdgeInsets.only(right: 1, bottom: 16),
        child: Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              children: [
                if (controller == null || !controller.value.isInitialized)
                  Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(widget.clip.thumbnatilUrl ?? ""),
                        fit: BoxFit.cover,
                      ),
                    ),
                  )
                else
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox.expand(
                      child: FittedBox(
                        fit: BoxFit.fill,
                        child: SizedBox(
                          width: controller.value.size.width,
                          height: controller.value.size.height,
                          child: VideoPlayer(controller),
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  top: 6,
                  right: 6,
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
                    ),
                  ),
                ),
                Positioned(
                  bottom: 8,
                  left: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            backgroundImage: AssetImage(AssetsPath.daivLogo),
                            radius: 10,
                          ),
                          5.wGap,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Daiv",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 10,
                                  shadows: [
                                    Shadow(blurRadius: 4, color: Colors.black)
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  CustomSvgIcons(
                                    icon: SvgIcons.musicIcon,
                                    color: Colors.white,
                                    height: 8,
                                  ),
                                  3.wGap,
                                  SizedBox(
                                    width: 90.w,
                                    child: Text(
                                      "User Audio",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: style.regularWhite14?.copyWith(
                                          color: Colors.white, fontSize: 8),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      Text(
                        widget.clip.title ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 8,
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
