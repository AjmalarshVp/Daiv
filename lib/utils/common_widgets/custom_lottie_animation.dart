import 'package:daiv/common_import.dart';
import 'package:lottie/lottie.dart';

class CustomLottieAnimation extends StatelessWidget {
  const CustomLottieAnimation({
    super.key,
    required this.assets,
    this.width,
    this.height,
    this.opacity,
    this.angle,
    this.controller,
    this.onLoaded,
  });

  final String assets;
  final double? height;
  final double? width;
  final double? opacity;
  final double? angle;
  final Function(LottieComposition)? onLoaded;
  final Animation<double>? controller;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: angle ?? 0,
      child: Opacity(
        opacity: opacity ?? 1,
        child: Lottie.asset(
          onLoaded: onLoaded,
          controller: controller,
          height: height,
          width: width,
          fit: BoxFit.fill,
          assets,
        ),
      ),
    );
  }
}

class LottieAnimation {
  static String aartiAnimation = "assets/lottie/aarti.json";
  static String bellAnimation = "assets/lottie/mandir_bell.json";
  static String hibiscusLeft = "assets/lottie/hibiscus_left.json";
  static String hibiscusRight = "assets/lottie/hibiscus_right.json";
  static String splashLogo = "assets/lottie/daiv logo.json";
  static String jasmineLeft = "assets/lottie/jasmine_left.json";
  static String jasmineRight = "assets/lottie/jasmine_right.json";
  static String lavenderLeft = "assets/lottie/lavender_left.json";
  static String lavenderRight = "assets/lottie/lavender_right.json";
  static String lotusLeft = "assets/lottie/lotus_left.json";
  static String lotusRight = "assets/lottie/lotus_right.json";
  static String neriuemLeft = "assets/lottie/nerium_left.json";
  static String neriuemRight = "assets/lottie/nerium_right.json";
  static String rLilyLeft = "assets/lottie/r_lily_left.json";
  static String rLilyRight = "assets/lottie/r_lily_right.json";
  static String rMariLeft = "assets/lottie/r_mari_left.json";
  static String rMariRight = "assets/lottie/r_mari_right.json";
  static String rRoseLeft = "assets/lottie/r_rose_left.json";
  static String rRoseRight = "assets/lottie/r_rose_right.json";
  static String springLeft = "assets/lottie/spring_left.json";
  static String springRight = "assets/lottie/spring_right.json";
  static String wLilyLeft = "assets/lottie/w_lily_left.json";
  static String wLilyRight = "assets/lottie/w_lily_right.json";
  static String wRoseLeft = "assets/lottie/w_rose_left.json";
  static String wRoseRight = "assets/lottie/w_rose_right.json";
  static String yMariLeft = "assets/lottie/y_mari_left.json";
  static String yMariRight = "assets/lottie/y_mari_right.json";
  static String meditationAnimation = "assets/lottie/meditation_animation.json";
  static String dietyGlowAnimation = "assets/lottie/glow.json";
  static String celebrationAnimation = "assets/lottie/celebration.json";
  static String namasteAnimation = "assets/lottie/namaste_animation.json";
  static String welcomeAnimation = "assets/lottie/welcome.json";
}
