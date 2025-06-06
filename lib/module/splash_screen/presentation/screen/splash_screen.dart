import 'package:daiv/common_import.dart';
import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/splash_screen/domain/refresh_token_repository_impl.dart';
import 'package:daiv/module/splash_screen/presentation/bloc/splash_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_lottie_animation.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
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

  // late VideoPlayerController controller2;
  bool isInitialized = false;
  bool hasNavigated = false;
  final ValueNotifier<bool> isInitialised = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();

    // controller = VideoPlayerController.asset(AssetsPath.splashVideo)
    //   ..initialize();

    controller = VideoPlayerController.asset(AssetsPath.splashVideo)
      ..setLooping(false)
      ..initialize().then((_) {
        setState(() {
          controller.play();
        });
      });

    // controller2 = VideoPlayerController.asset(AssetsPath.splashVideo)
    //   ..initialize();

    controller.play();
    // controller2.play();

    // controller.addListener(() {
    //   if (controller.value.isInitialized) {
    //     isInitialised.value = true;
    //
    //     // if (controller.value.position.inSeconds > 0) {
    //     //   updateDateDuration.value = controller.value.position.inSeconds /
    //     //       controller.value.duration.inSeconds;
    //     // }
    //   }
    // });

    controller.addListener(() {
      if (controller.value.isInitialized) {
        isInitialised.value = true;
      }
    });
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
          listener: (BuildContext context, SplashState state) async {
            if (state is NoActiveSession) {
              await Future.delayed(const Duration(milliseconds: 1100), () {
                context.go(Routes.walkThroughScreen);
              });
            }

            if (state is SessionActive) {
              await Future.delayed(const Duration(milliseconds: 1100), () {
                context.go(Routes.mainTab);
              });
            }
          },
          child: Scaffold(
            body: ValueListenableBuilder<bool>(
                valueListenable: isInitialised,
                builder: (context, value, _) {
                  if (value) {
                    return Stack(
                      fit: StackFit.loose,
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height,
                          width: MediaQuery.of(context).size.width,
                          child: Center(child: VideoPlayer(controller)),
                        ),
                        // Align(
                        //   child: AspectRatio(
                        //       aspectRatio: controller.value.aspectRatio,
                        //       child: VideoPlayer(controller2)),
                        // ),
                      ],
                    );
                    //
                  } else {
                    return const SizedBox();
                  }
                }),
          ),
        ),
      ),
    );
  }
}
