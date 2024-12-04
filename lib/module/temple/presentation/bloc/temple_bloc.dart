import 'package:daiv/utils/common_widgets/custom_lottie_animation.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'temple_event.dart';
part 'temple_state.dart';

class TempleBloc extends Bloc<TempleEvent, TempleState> {
  TempleBloc() : super(TempleInitial()) {
    on<FlowerShowerEvent>(_flowerShowerEvent);
  }
  _flowerShowerEvent(FlowerShowerEvent event, Emitter<TempleState> emit) {
    String flowerLeftAnimation = '';
    String flowerRightAnimation = '';

    switch (event.assetName) {
      case AssetsPath.wRose:
        return {
          "left": LottieAnimation.wRoseLeft,
          "right": LottieAnimation.wRoseRight
        };
      case AssetsPath.hibiscus:
        return {
          "left": LottieAnimation.hibiscusLeft,
          "right": LottieAnimation.hibiscusRight
        }; // Example placeholder
      case AssetsPath.lotus:
        return {
          "left": LottieAnimation.lotusLeft,
          "right": LottieAnimation.lotusRight
        };
      case AssetsPath.rLily:
        return {
          "left": LottieAnimation.rLilyLeft,
          "right": LottieAnimation.rLilyRight
        };
      case AssetsPath.spring:
        return {
          "left": LottieAnimation.springLeft,
          "right": LottieAnimation.springRight
        };
      case AssetsPath.neriuem:
        return {
          "left": LottieAnimation.neriuemLeft,
          "right": LottieAnimation.neriuemRight
        };
      case AssetsPath.lavender:
        return {
          "left": LottieAnimation.lavenderLeft,
          "right": LottieAnimation.lavenderRight
        };
      case AssetsPath.rMari:
        return {
          "left": LottieAnimation.rMariLeft,
          "right": LottieAnimation.rMariRight
        };
      case AssetsPath.yMari:
        return {
          "left": LottieAnimation.yMariLeft,
          "right": LottieAnimation.yMariRight
        };
      case AssetsPath.wLily:
        return {
          "left": LottieAnimation.wLilyLeft,
          "right": LottieAnimation.wLilyRight
        };
      case AssetsPath.jasmine:
        return {
          "left": LottieAnimation.jasmineLeft,
          "right": LottieAnimation.jasmineRight
        };
      case AssetsPath.rRose:
        return {
          "left": LottieAnimation.rRoseLeft,
          "right": LottieAnimation.rRoseRight
        };
      default:
        return {"left": "Unknown", "right": "Unknown"};
    }

    emit(FlowerShowerState(
        leftAssets: flowerLeftAnimation, rightAssets: flowerRightAnimation));
  }
}
