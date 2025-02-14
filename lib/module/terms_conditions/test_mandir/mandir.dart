import 'dart:io';

import 'package:daiv/module/terms_conditions/test_mandir/widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lottie/lottie.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'dart:math' as math;

import '../../../utils/common_widgets/custom_app_bar.dart';
import '../../../utils/common_widgets/custom_lottie_animation.dart';
import '../../../utils/common_widgets/custom_scaffold.dart';
import '../../../utils/constants/assets_path.dart';

class MandirTest extends StatefulWidget {
  const MandirTest({super.key});

  @override
  State<StatefulWidget> createState() => _MandirTestState();
}

class _MandirTestState extends State<MandirTest>
    with SingleTickerProviderStateMixin {
  List<Uint8List>? _images;
  List<Uint8List>? _imagesR;
  Map<String, List<Uint8List>> _flowerImages = {};
  Map<String, List<Uint8List>> _flowerImagesR = {};
  late AnimationController _controller;
  late double radius;

  String _selectedFlower = AssetsPath.rLily;
  String _selectedBackgroundImage = AssetsPath.ramaImage;

  @override
  void initState() {
    super.initState();
    _loadAllImages();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 5),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    radius = MediaQuery.of(context).size.width / 2 - 50; // Safe to call here
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  void _startOrbit() {
    if (_controller.isAnimating) {
      _controller.stop();
      setState(() {}); // Trigger rebuild to position image at bottom
    } else {
      _controller.repeat();
    }
  }

  final AudioPlayer _audioPlayer = AudioPlayer();
  Future<void> _playBellSound() async {
    try {
      print("🔔 Button tapped, attempting to play sound...");

      // Load asset file into a temporary directory
      final byteData = await rootBundle.load('assets/tune/bell_sound.mp3');

      final file =
          File('${(await getTemporaryDirectory()).path}/bell_sound.mp3');
      await file.writeAsBytes(byteData.buffer.asUint8List(), flush: true);

      // Set the file as audio source and play
      await _audioPlayer.setFilePath(file.path);

      await _audioPlayer.play();
    } catch (e) {}
  }

  Future<void> _playshankSound() async {
    try {
      print("🔔 Button tapped, attempting to play sound...");

      // Load asset file into a temporary directory
      final byteData = await rootBundle.load('assets/tune/shank_sound.mp3');

      final file =
          File('${(await getTemporaryDirectory()).path}/bell_sound.mp3');
      await file.writeAsBytes(byteData.buffer.asUint8List(), flush: true);

      // Set the file as audio source and play
      await _audioPlayer.setFilePath(file.path);

      await _audioPlayer.play();
    } catch (e) {}
  }

  Future<Uint8List> _readFileBytes(String filePath) async {
    ByteData bd = await rootBundle.load(filePath);
    return bd.buffer.asUint8List(bd.offsetInBytes, bd.lengthInBytes);
  }

  Widget _buildIconButton(String imagePath, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: InkWell(
        onTap: onTap,
        child: CircleAvatar(
          radius: 30,
          backgroundImage: AssetImage(imagePath),
        ),
      ),
    );
  }

  Widget _buildCircleAvatar(String imagePath) {
    return Padding(
      padding: const EdgeInsets.all(2.0),
      child: InkWell(
        onTap: () {
          _selectBackgroundImage(imagePath);
        },
        child: CircleAvatar(
          radius: 20,
          backgroundImage: AssetImage(imagePath),
        ),
      ),
    );
  }

  Future<void> _loadAllImages() async {
    print("Loading all images...");

    _flowerImages[AssetsPath.rLily] = [
      await _readFileBytes("./assets/png/rLily.png")
    ];
    _flowerImages[AssetsPath.rRose] = [
      await _readFileBytes("./assets/png/rRose.png")
    ];
    _flowerImages[AssetsPath.yMari] = [
      await _readFileBytes("./assets/png/yMari.png")
    ];
    _flowerImages[AssetsPath.hibiscus] = [
      await _readFileBytes("./assets/png/hibiscus.png")
    ];

    _flowerImagesR[AssetsPath.rLily] = [
      await _readFileBytes("./assets/png/rLily.png")
    ];
    _flowerImagesR[AssetsPath.rRose] = [
      await _readFileBytes("./assets/png/rRose.png")
    ];
    _flowerImagesR[AssetsPath.yMari] = [
      await _readFileBytes("./assets/png/yMari.png")
    ];
    _flowerImagesR[AssetsPath.hibiscus] = [
      await _readFileBytes("./assets/png/hibiscus.png")
    ];

    print("Images loaded. Selecting initial flower: $_selectedFlower");

    _selectFlower(_selectedFlower);
  }

  void _selectFlower(String flower) {
    print("Selecting flower: $flower");

    List<Uint8List>? newImages = _flowerImages[flower];
    List<Uint8List>? newImagesR = _flowerImagesR[flower];

    if (newImages != null && newImagesR != null) {
      print("Images found for $flower. Updating state.");

      setState(() {
        _selectedFlower = flower;
        _images = newImages;
        _imagesR = newImagesR;
      });
      print(
          "setState called. _images length: ${_images?.length}, _imagesR length: ${_imagesR?.length}");
    } else {
      print("Error: Images not found for $flower");
    }
  }

  void _selectBackgroundImage(String imagePath) {
    setState(() {
      _selectedBackgroundImage = imagePath;
    });
  }

  @override
  Widget build(BuildContext context) {
    print("Building widget. _selectedFlower: $_selectedFlower");
    double radius = MediaQuery.of(context).size.width / 2 -
        50; // Radius based on screen width

    if (_images == null || _imagesR == null) {
      print("Images are null. Showing loading indicator.");
      return MaterialApp(
        title: 'SakuraBlizzard',
        home: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
          ),
          backgroundColor: Colors.white,
          body: const Center(child: CircularProgressIndicator()),
        ),
      );
    }

    print("Images are not null. Displaying ImageRainView.");

    final double w = MediaQuery.of(context).size.width;
    final double h = MediaQuery.of(context).size.height -
        MediaQuery.of(context).padding.top -
        kBottomNavigationBarHeight -
        kToolbarHeight;

    return  CustomScaffold(
        // backgroundColor: Colors.redAccent,
        // backgroundColor:        Color(0xffFA8128),

    // appBar: CustomAppBar(
    //     title: 'Daiv Mandir',
    //   ),
        body: SafeArea(
          child: Container(
            width: MediaQuery.sizeOf(context).width,
            decoration: BoxDecoration(
              color:      Color(0xffFA8128),
              image: DecorationImage(
                image: AssetImage(_selectedBackgroundImage),
                fit: BoxFit.fill,
              ),
            ),
            child: Stack(
              children: [
                ImageRainView(
                  key: ValueKey(_selectedFlower),
                  viewSize: Size(w, h),
                  fps: 60,
                  images: _images!,
                  backImages: _imagesR!,
                  child: SizedBox.shrink(),
                ),
                Container(
                  width: MediaQuery.sizeOf(context).width,
                  child: Expanded(
                    // The crucial change: Wrap with Expanded
                    child: Column(
                      // crossAxisAlignment: CrossAxisAlignment.center,
                      // mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _buildCircleAvatar(AssetsPath.ramaImage),
                              _buildCircleAvatar(AssetsPath.domeImg),
                              _buildCircleAvatar(AssetsPath.vrata),
                              _buildCircleAvatar(AssetsPath.saraswati),
                              _buildCircleAvatar(AssetsPath.saraswati2),
                              _buildCircleAvatar(AssetsPath.mytho),
                              _buildCircleAvatar(AssetsPath.mytho2),
                              _buildCircleAvatar(AssetsPath.homa),
                              _buildCircleAvatar(AssetsPath.devaa),
                              _buildCircleAvatar(AssetsPath.bhagavadgita),
                              _buildCircleAvatar(AssetsPath.cartidol),
                              _buildCircleAvatar(AssetsPath.mytho2),
                              _buildCircleAvatar(AssetsPath.homa),
                              _buildCircleAvatar(AssetsPath.devaa),
                              _buildCircleAvatar(AssetsPath.bhagavadgita),
                              _buildCircleAvatar(AssetsPath.cartidol),
                            ],
                          ),
                        ),
                        const Spacer(),
                        Align(
                          alignment: Alignment.center,
                          child: AnimatedBuilder(
                            animation: _controller,
                            builder: (context, child) {
                              double angle = _controller.isAnimating
                                  ? _controller.value * 2 * math.pi
                                  : math.pi /
                                      2; // Bottom center angle when stopped
                              double x = radius * math.cos(angle);
                              double y = radius * math.sin(angle);

                              return Transform.translate(
                                offset: Offset(x, y),
                                child: ClipOval(
                                  child: Image.asset(
                                    AssetsPath.aartiIcon,
                                    width: 100,
                                    height: 100,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        //


                  //       Align(
                  //         alignment: Alignment.center,
                  //         child:
                  //
                  //         AnimatedBuilder(
                  //         animation: _controller,
                  //         builder: (context, child) {
                  //           double angle = _controller.isAnimating
                  //               ? _controller.value * 2 * math.pi
                  //               : math.pi / 2; // Bottom center angle when stopped
                  //           double x = radius * math.cos(angle);
                  //           double y = radius * math.sin(angle);
                  //
                  //           return Transform.translate(
                  //             offset: Offset(x, y),
                  //             child: ClipOval(
                  //               child: Lottie.asset(
                  //                 LottieAnimation.aartiAnimation, // Your Lottie animation asset
                  //                 width: 100,
                  //                 height: 100,
                  //                 fit: BoxFit.cover,
                  //               ),
                  //             ),
                  //           );
                  //         },
                  //       ),
                  //
                  // ),
                        const Spacer(),
                        Align(
                            alignment: Alignment.bottomLeft,
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(2.0),
                                  child: InkWell(
                                    onTap: () {
                                      _playshankSound();
                                    },
                                    child: CircleAvatar(
                                      backgroundColor: Colors.transparent,
                                      radius: 30,
                                      backgroundImage:
                                          AssetImage(AssetsPath.shankIcon),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(2.0),
                                  child: InkWell(
                                    onTap: _playBellSound,
                                    child: Image.asset(
                                      // Use Image.asset directly
                                      AssetsPath.bellIcon,
                                      height: 50, // Adjust height as needed
                                      width: 50, // Adjust width as needed
                                      fit: BoxFit
                                          .contain, // Or other BoxFit as needed
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(2.0),
                                  child: InkWell(
                                    onTap: () {
                                      _startOrbit();
                                    },
                                    child: Image.asset(
                                      // Use Image.asset directly
                                      AssetsPath.aartiIcon,
                                      height: 80, // Adjust height as needed
                                      width: 80, // Adjust width as needed
                                      fit: BoxFit
                                          .contain, // Or other BoxFit as needed
                                    ),
                                  ),
                                ),
                              ],
                            )),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: SpeedDial(
                            backgroundColor: Colors.transparent,
                            child: Image.asset(_selectedFlower),
                            // animatedIcon: AnimatedIcons.menu_close,
                            overlayOpacity: 0.1,
                            children: [
                              SpeedDialChild(
                                child: Image.asset(AssetsPath.rLily),
                                onTap: () => _selectFlower(AssetsPath.rLily),
                              ),
                              SpeedDialChild(
                                child: Image.asset(AssetsPath.rRose),
                                onTap: () => _selectFlower(AssetsPath.rRose),
                              ),
                              SpeedDialChild(
                                child: Image.asset(AssetsPath.yMari),
                                onTap: () => _selectFlower(AssetsPath.yMari),
                              ),
                              SpeedDialChild(
                                child: Image.asset(AssetsPath.hibiscus),
                                onTap: () => _selectFlower(AssetsPath.hibiscus),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

    );
  }
}
