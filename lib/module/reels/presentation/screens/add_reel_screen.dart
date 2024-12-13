import 'dart:io';

import 'package:camera/camera.dart';
import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/presentation/screens/astro_details_screen.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class AddReelScreen extends StatefulWidget {
  const AddReelScreen({super.key});

  @override
  _AddReelScreenState createState() => _AddReelScreenState();
}

class _AddReelScreenState extends State<AddReelScreen> {
  late CameraController _controller;
  Future<void>? _initializeControllerFuture;
  FlashMode flashMode = FlashMode.off;
  VideoPlayerController? _videoPlayerController;
  bool _isRecording = false;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    getCamera();
  }

  void getCamera() async {
    final cameras = await availableCameras();
    final firstCamera = cameras.first;
    _controller = CameraController(
      firstCamera,
      ResolutionPreset.high,
    );
    _initializeControllerFuture = _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    _videoPlayerController?.dispose();
    super.dispose();
  }

  void _playVideo() {
    setState(() {
      _videoPlayerController =
          VideoPlayerController.file(File(recordedFile!.path))
            ..initialize().then((_) {
              setState(() {});
              _videoPlayerController!.play();
            });
    });
  }

  // Method to pick video from gallery
  Future<void> _pickVideo() async {
    final XFile? video = await _picker.pickVideo(source: ImageSource.gallery);

    if (video != null) {
      setState(() {
        recordedFile = video;
        _videoPlayerController = VideoPlayerController.file(File(video.path))
          ..initialize().then((_) {
            setState(() {}); // Refresh the UI after initialization
            _videoPlayerController!
                .play(); // Start playing the video automatically
          });
      });
    }
  }

  void _toggleFlash() async {
    setState(() {
      if (flashMode == FlashMode.off) {
        flashMode = FlashMode.torch;
      } else {
        flashMode = FlashMode.off;
      }
    });
    await _controller.setFlashMode(flashMode);
  }

  void _toggleRecording() async {
    if (_isRecording) {
      // Stop recording
      final file = await _controller.stopVideoRecording();
      setState(() {
        recordedFile = file;
        _isRecording = false; // Stop recording
      });
      _playVideo(); // Play the recorded video
    } else {
      // Start recording
      await _controller.startVideoRecording();
      setState(() {
        _isRecording = true; // Start recording
      });
    }
  }

  XFile? recordedFile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        backGroundColor: Colors.white,
        title: '',
        action: [
          GestureDetector(
            onTap: _toggleFlash,
            child: CustomSvgIcons(
              icon: flashMode == FlashMode.torch
                  ? SvgIcons.astroIcon
                  : SvgIcons.flashIcon,
            ),
          ),
          20.wGap,
        ],
      ),
      body: FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return Column(
              children: [
                Expanded(
                  child: recordedFile == null
                      ? CameraPreview(
                          _controller,
                        )
                      : _videoPlayerController != null &&
                              _videoPlayerController!.value.isInitialized
                          ? GestureDetector(
                              onTap: () {
                                if (_videoPlayerController?.value.isPlaying ??
                                    false) {
                                  _videoPlayerController?.pause();
                                } else {
                                  _videoPlayerController?.play();
                                }
                              },
                              child: FittedBox(
                                fit: BoxFit.fill,
                                child: SizedBox(
                                  width: 1,
                                  height: 1,
                                  child: VideoPlayer(_videoPlayerController!),
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                ),
                Container(
                  height: 85,
                  width: double.maxFinite,
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: _pickVideo,
                        child: CustomSvgIcons(
                          icon: SvgIcons.galleryIcon,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (recordedFile == null) {
                            _toggleRecording();
                          } else {
                            setState(() {
                              recordedFile = null;
                              _isRecording = false;
                            });
                            context.push(
                              Routes.editReelScreen,
                              extra: _videoPlayerController,
                            );
                          }
                        },
                        child: recordedFile == null
                            ? Icon(
                                _isRecording
                                    ? Icons.stop
                                    : Icons.fiber_manual_record,
                                color: _isRecording ? Colors.red : Colors.green,
                                size: 70,
                              )
                            : const Icon(
                                Icons.check_circle,
                                size: 70,
                              ),
                      ),
                      CustomSvgIcons(icon: SvgIcons.camSwitch),
                    ],
                  ),
                ),
                if (_isRecording)
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "Recording in progress...",
                      style: TextStyle(
                          color: Colors.red, fontWeight: FontWeight.bold),
                    ),
                  ),
              ],
            );
            
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}



