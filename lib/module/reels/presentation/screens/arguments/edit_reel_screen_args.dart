import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class EditReelScreenArgs {
  const EditReelScreenArgs({
    required this.recordedFile,
    required this.videoPlayerController,
    required this.reelBlocCtx,
  });

  final XFile recordedFile;
  final VideoPlayerController videoPlayerController;
  final BuildContext reelBlocCtx;
}
