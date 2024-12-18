import 'package:camera/camera.dart';
import 'package:video_player/video_player.dart';

class EditReelScreenArgs {
  const EditReelScreenArgs({
    required this.recordedFile,
    required this.videoPlayerController,
  });

  final XFile recordedFile;
  final VideoPlayerController videoPlayerController;
}
