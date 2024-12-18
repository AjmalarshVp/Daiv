import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class MyPost extends StatelessWidget {
  final VoidCallback onPressed;
  final String reelUrl;

  const MyPost({
    super.key,
    required this.onPressed,
    required this.reelUrl,
  });

  @override
  Widget build(BuildContext context) {
    VideoPlayerController controller =
        VideoPlayerController.networkUrl(Uri.parse(reelUrl))..initialize();
    return GestureDetector(
      onTap: onPressed,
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
          child: VideoPlayer(controller),
        ),
      ),
    );
  }
}
