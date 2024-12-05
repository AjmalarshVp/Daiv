import 'package:daiv/common_import.dart';
import 'package:daiv/module/splash_screen/presentation/bloc/splash_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_lottie_animation.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  goToSignup(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 3));
    if (context.mounted) {
      context.go(Routes.walkThroughScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    goToSignup(context);
    return CustomScaffold(
      body: BlocProvider(
        create: (BuildContext context) =>
            SplashBloc()..add(CheckActiveSession()),
        child: BlocListener<SplashBloc, SplashState>(
          listener: (BuildContext context, SplashState state) {
            if (state is NoActiveSession) {
              context.go(Routes.walkThroughScreen);
            }
            if (state is SessionActive) {
              context.go(Routes.homeScreen);
            }
          },
          child: Stack(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: Image.asset(
                  AssetsPath.bg,
                  fit: BoxFit.fill,
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: SizedBox(
                  width: MediaQuery.of(context).size.height * 0.25,
                  height: MediaQuery.of(context).size.height * 0.25,
                  child: CustomLottieAnimation(
                    assets: LottieAnimation.splashLogo,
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
