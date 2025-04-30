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
  final ValueNotifier<bool> isInitialised = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.asset("assets/video/daiv_splash.mp4")
      ..initialize();

    controller.play();
    controller.addListener(() {
      if (controller.value.isInitialized) {
        isInitialised.value = true;

        // if (controller.value.position.inSeconds > 0) {
        //   updateDateDuration.value = controller.value.position.inSeconds /
        //       controller.value.duration.inSeconds;
        // }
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
          listener: (BuildContext context, SplashState state) {
            if (state is NoActiveSession) {
              context.go(Routes.walkThroughScreen);
            }
            if (state is SessionActive) {
              context.go(Routes.mainTab);
            }
          },
          child: ValueListenableBuilder<bool>(
              valueListenable: isInitialised,
              builder: (context, value, _) {
                if (value) {
                  return SizedBox(
                    height: MediaQuery.of(context).size.height,
                    width: MediaQuery.of(context).size.width,
                    child: VideoPlayer(controller),
                  );
                } else {
                  return const SizedBox();
                }
              }),
        ),
      ),
    );
  }
}
