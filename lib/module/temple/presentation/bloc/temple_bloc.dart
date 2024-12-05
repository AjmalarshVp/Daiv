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
        flowerLeftAnimation = LottieAnimation.wRoseLeft;
        flowerRightAnimation = LottieAnimation.wRoseRight;

      case AssetsPath.hibiscus:
        flowerLeftAnimation = LottieAnimation.hibiscusLeft;
        flowerRightAnimation = LottieAnimation.hibiscusRight;
      // Example placeholder
      case AssetsPath.lotus:
        flowerLeftAnimation = LottieAnimation.lotusLeft;
        flowerRightAnimation = LottieAnimation.lotusRight;

      case AssetsPath.rLily:
        flowerLeftAnimation = LottieAnimation.rLilyLeft;
        flowerRightAnimation = LottieAnimation.rLilyRight;

      case AssetsPath.spring:
        flowerLeftAnimation = LottieAnimation.springLeft;
        flowerRightAnimation = LottieAnimation.springRight;

      case AssetsPath.neriuem:
        flowerLeftAnimation = LottieAnimation.neriuemLeft;
        flowerRightAnimation = LottieAnimation.neriuemRight;

      case AssetsPath.lavender:
        flowerLeftAnimation = LottieAnimation.lavenderLeft;
        flowerRightAnimation = LottieAnimation.lavenderRight;

      case AssetsPath.rMari:
        flowerLeftAnimation = LottieAnimation.rMariLeft;
        flowerRightAnimation = LottieAnimation.rMariRight;

      case AssetsPath.yMari:
        flowerLeftAnimation = LottieAnimation.yMariLeft;
        flowerRightAnimation = LottieAnimation.yMariRight;

      case AssetsPath.wLily:
        flowerLeftAnimation = LottieAnimation.wLilyLeft;
        flowerRightAnimation = LottieAnimation.wLilyRight;

      case AssetsPath.jasmine:
        flowerLeftAnimation = LottieAnimation.jasmineLeft;
        flowerRightAnimation = LottieAnimation.jasmineRight;

      case AssetsPath.rRose:
        flowerLeftAnimation = LottieAnimation.rRoseLeft;
        flowerRightAnimation = LottieAnimation.rRoseRight;

      default:
        flowerLeftAnimation = '';
        flowerRightAnimation = '';
    }
    if (flowerLeftAnimation != '' && flowerRightAnimation != '') {
      emit(FlowerShowerState(
          leftAssets: flowerLeftAnimation, rightAssets: flowerRightAnimation));
    }
  }
}
