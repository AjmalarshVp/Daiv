import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class MyPost extends StatefulWidget {
  final VoidCallback onPressed;
  final String reelUrl;

  const MyPost({
    super.key,
    required this.onPressed,
    required this.reelUrl,
  });

  @override
  State<MyPost> createState() => _MyPostState();
}

class _MyPostState extends State<MyPost> {
  late VideoPlayerController controller;

  final ValueNotifier<bool> isInitialised = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.networkUrl(Uri.parse(widget.reelUrl))
      ..initialize();

    controller.play();

    controller.addListener(() {
      if (controller.value.isInitialized) {
        isInitialised.value = true;
      }
    });
  }

  @override
  void dispose() {
    controller.pause();
    controller.dispose();
    isInitialised.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onPressed,
      child: Container(
        margin: const EdgeInsets.all(4),
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey[350],
          borderRadius: BorderRadius.circular(15),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: AspectRatio(
            aspectRatio: controller.value.aspectRatio,
            child: ValueListenableBuilder<bool>(
                valueListenable: isInitialised,
                builder: (context, value, _) {
                  if (value) {
                    return VideoPlayer(controller);
                  } else {
                    return const SizedBox();
                  }
                }),
          ),
        ),
      ),
    );
  }
}
