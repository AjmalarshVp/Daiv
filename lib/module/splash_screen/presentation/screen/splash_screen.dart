import 'package:daiv/common_import.dart';
import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/splash_screen/domain/refresh_token_repository_impl.dart';
import 'package:daiv/module/splash_screen/presentation/bloc/splash_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_lottie_animation.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late VideoPlayerController controller;

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.asset("")..initialize();

    controller.play();
    controller.addListener(() {});
  }

  @override
  void dispose() {
    controller.pause();
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: BlocProvider(
        create: (BuildContext context) =>
            SplashBloc(RefreshTokenRepositoryImpl())..add(CheckActiveSession()),
        child: BlocListener<SplashBloc, SplashState>(
          listener: (BuildContext context, SplashState state) {
            if (state is NoActiveSession) {
              context.go(Routes.walkThroughScreen);
            }
            if (state is SessionActive) {
              context.go(Routes.mainTab);
            }
          },
          child: Center(
            child: AspectRatio(
                aspectRatio: controller.value.aspectRatio,
                child: VideoPlayer(controller)),
          ),

          // Stack(
          //   children: [
          //     SizedBox(
          //       height: MediaQuery.of(context).size.height,
          //       width: MediaQuery.of(context).size.width,
          //       child: Image.asset(
          //         AssetsPath.mvpbg,
          //         // AssetsPath.bg,
          //         fit: BoxFit.fill,
          //       ),
          //     ),
          //     Align(
          //       alignment: Alignment.center,
          //       child: Column(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         children: [
          //           SizedBox(
          //             width: MediaQuery.of(context).size.height * 0.25,
          //             height: MediaQuery.of(context).size.height * 0.25,
          //             child: CustomLottieAnimation(
          //               assets: LottieAnimation.splashLogo,
          //             ),
          //           ),
          //           Row(
          //             mainAxisAlignment: MainAxisAlignment.center,
          //             children: [
          //               Transform.rotate(
          //                 angle: 26.5 * 3.14159 / 180,
          //                 child: const Text(
          //                   'दैव',
          //                   style: TextStyle(
          //                     fontSize: 30,
          //                     fontWeight: FontWeight.w700,
          //                     color: Color(0xFF5E3516),
          //                   ),
          //                 ),
          //               ),
          //               6.wGap,
          //               Transform.translate(
          //                 offset: const Offset(0, 10),  // Move the star image down by 5 units
          //                 child: Image.asset(
          //                   AssetsPath.star,
          //                   width: 30,
          //                   height: 30,
          //                 ),
          //               ),
          //               6.wGap,
          //               Transform.translate(
          //                 offset: const Offset(0, -5),
          //                 child: Transform.rotate(
          //                   angle: -26.5 * 3.14159 / 180,
          //                   child: const Text(
          //                     'Daiv',
          //                     style: TextStyle(
          //                       fontSize: 25,
          //                       fontWeight: FontWeight.w700,
          //                       color: Color(0xFF5E3516),
          //                     ),
          //                   ),
          //                 ),
          //               ),
          //             ],
          //           ),
          //         ],
          //       ),
          //     )
          //   ],
          // ),
        ),
      ),
    );
  }
}
