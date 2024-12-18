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
  late VideoPlayerController _controller;

  late Future<void> controller;

  // late XFile thumbnailFile;

  final ValueNotifier<bool> status = ValueNotifier(false);

  getThumbnail() async {
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.reelUrl));

    controller = _controller.initialize();

    _controller.play();

    // thumbnailFile = await VideoThumbnail.thumbnailFile(
    //   video: widget.reelUrl,
    //   thumbnailPath: (await getTemporaryDirectory()).path,
    //   imageFormat: ImageFormat.WEBP,
    //   maxHeight: 100,
    //   quality: 100,
    // );
  }

  @override
  void initState() {
    super.initState();
    getThumbnail();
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
        child: FutureBuilder(
            future: controller,
            builder: (context, snapshot) {
              print(snapshot.connectionState);
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[350],
                    borderRadius: BorderRadius.circular(15),
                  ),
                );
              } else {
                return ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: VideoPlayer(_controller));
              }
            }),
      ),
    );
  }
}
