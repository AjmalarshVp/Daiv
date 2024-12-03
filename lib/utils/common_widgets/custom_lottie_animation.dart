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
  static String flowerLeftAnimation = "assets/lottie/flower_shower_left.json";
  static String flowerRightAnimation = "assets/lottie/flower_shower_right.json";
  static String splashLogo = "assets/lottie/daiv logo.json";
}
