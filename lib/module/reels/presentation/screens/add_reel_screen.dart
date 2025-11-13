import 'dart:io';

import 'package:camera/camera.dart';
import 'package:daiv/module/reels/presentation/screens/arguments/add_reel_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

import 'arguments/edit_reel_screen_args.dart';

class AddReelScreen extends StatefulWidget {
  const AddReelScreen({super.key, required this.args});

  final AddReelScreenArgs args;

  @override
  AddReelScreenState createState() => AddReelScreenState();
}

class AddReelScreenState extends State<AddReelScreen> {
  late CameraController _controller;
  FlashMode flashMode = FlashMode.off;
  VideoPlayerController? _videoPlayerController;
  bool _isRecording = false;
  final ImagePicker _picker = ImagePicker();

  ValueNotifier<bool> initialised = ValueNotifier(false);

  CameraDescription? currentCamera;

  @override
  void initState() {
    super.initState();
    // getCamera();
  }

  Future<void> getCamera() async {
    final cameras = await availableCameras();
    currentCamera = cameras.first;
    _controller = CameraController(
      currentCamera!,
      ResolutionPreset.medium,
    );
    try {
      await _controller.initialize();
    } catch (e) {
      if (context.mounted) {
        context.pop();
      }
      return;
    }
    initialised.value = true;
  }

  void switchCamera() async {
    final cameras = await availableCameras();
    if (currentCamera == cameras[0]) {
      currentCamera = cameras[1];
    } else {
      currentCamera = cameras[0];
    }

    _controller = CameraController(
      currentCamera!,
      ResolutionPreset.medium,
    );
    await _controller.initialize();
    setState(() {});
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

  Future<void> _pickVideo() async {
    final XFile? video = await _picker.pickVideo(source: ImageSource.gallery);

    if (video != null) {
      setState(() {
        recordedFile = video;
        isGalleryVideo = true;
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
      final file = await _controller.stopVideoRecording();
      setState(() {
        recordedFile = file;
        isGalleryVideo = false;
        _isRecording = false;
      });
      _playVideo();
    } else {
      // Start recording
      await _controller.startVideoRecording();
      setState(() {
        _isRecording = true;
      });
    }
  }

  XFile? recordedFile;
  bool isGalleryVideo = false;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        backGroundColor: Colors.white,
        title: '',
        action: recordedFile == null || !isGalleryVideo
            ? <Widget>[
                GestureDetector(
                  onTap: _toggleFlash,
                  child: CustomSvgIcons(
                    icon: flashMode == FlashMode.torch
                        ? SvgIcons.flashoffIcon
                        : SvgIcons.flashIcon,
                  ),
                ),
                20.wGap,
              ]
            : <Widget>[],
      ),
      body: ValueListenableBuilder<bool>(
        valueListenable: initialised,
        builder: (context, value, _) {
          if (value) {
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
                        child: recordedFile == null
                            ? CustomSvgIcons(
                                icon: SvgIcons.galleryIcon,
                              )
                            : Container(),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (recordedFile == null) {
                            _toggleRecording();
                          } else {
                            XFile? reel = recordedFile;
                            setState(() {
                              recordedFile = null;
                              _isRecording = false;
                            });
                            if (reel != null &&
                                _videoPlayerController != null) {
                              context.push(
                                Routes.editReelScreen,
                                extra: EditReelScreenArgs(
                                  recordedFile: reel,
                                  videoPlayerController:
                                      _videoPlayerController!,
                                  reelBlocCtx: widget.args.reelBlocCtx,
                                ),
                              );
                            }
                          }
                        },
                        child: recordedFile == null
                            ? Container(
                                height: 100.h,
                                width: 100.w,
                                padding: _isRecording
                                    ? const EdgeInsets.all(12)
                                    : const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: _isRecording ? 4 : 1,
                                  ),
                                ),
                                child: Container(
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xffCD9738),
                                  ),
                                ),
                                // child: Icon(
                                //   Icons.fiber_manual_record,
                                //   color: const Color(0xffCD9738),
                                //   size: _isRecording ? 30 : 70,
                                // ),
                              )
                            : SizedBox(
                                width: 330,
                                child: CommonElevatedButton(
                                  onPressed: () {
                                    if (recordedFile == null) {
                                      _toggleRecording();
                                    } else {
                                      XFile? reel = recordedFile;
                                      setState(() {
                                        recordedFile = null;
                                        _isRecording = false;
                                      });
                                      if (reel != null &&
                                          _videoPlayerController != null) {
                                        context.push(
                                          Routes.editReelScreen,
                                          extra: EditReelScreenArgs(
                                            recordedFile: reel,
                                            videoPlayerController:
                                                _videoPlayerController!,
                                            reelBlocCtx:
                                                widget.args.reelBlocCtx,
                                          ),
                                        );
                                      }
                                    }
                                  },
                                  label: 'Done',
                                ),
                              ),
                      ),
                      recordedFile == null
                          ? GestureDetector(
                              onTap: switchCamera,
                              child: CustomSvgIcons(icon: SvgIcons.camSwitch))
                          : Container(),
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
