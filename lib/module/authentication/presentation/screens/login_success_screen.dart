import 'dart:async';

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/authentication/domain/auth_repository_impl.dart';
import 'package:daiv/module/authentication/presentation/bloc/auth_bloc.dart';
import 'package:daiv/module/registration/presentation/screens/arguments/registration_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_lottie_animation.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:lottie/lottie.dart';

class LoginSuccessScreen extends StatefulWidget {
  const LoginSuccessScreen({super.key, required this.args}); // <-- args made nullable

  final RegistrationScreenArgs args;
  @override
  State<LoginSuccessScreen> createState() => _LoginSuccessScreenState();
}

class _LoginSuccessScreenState extends State<LoginSuccessScreen> {
  // <-- nullable type
  @override
  Widget build(BuildContext context) {
    // Future.delayed(const Duration(seconds: 2)).then((onValue) {
    //   if (context.mounted) {
    //     context.push(
    //       // Routes.homeScreen,
    //       Routes.mainTab,
    //     );
    //   }});

    final theme = Theme.of(context);
    final AppLocalizations appLocalizations = AppLocalizations.of(context)!;

    // fallback values in case args is null
    final phoneNumber = widget.args?.phoneNumber ?? '';
    final needRegister = widget.args?.needRegister ?? false;
    return CustomScaffold(
      appBar: CustomAppBar(title: ''
      ),
      body: BlocProvider(
        create: (_) => AuthBloc(signInApi: AuthApiImpl())..add(GoToEvent()),
        child: BlocListener<AuthBloc, AuthState>(
          listener: (BuildContext context, AuthState state) {
            if (state is GoToState) {
              if (widget.args!.needRegister) {
                context.push(
                  Routes.registrationScreen,
                  extra: RegistrationScreenArgs(
                    phoneNumber: widget.args!.phoneNumber,
                    needRegister: widget.args!.needRegister,
                  ),
                );
              } else {
                context.go(Routes.mainTab);
              }
            }
          },
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Use Stack to overlay Lottie on top of the image
                Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background image
                    Container(
                      width: 280.w,
                      height: 280.h,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(AssetsPath.signupSuccessBg3),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    // Lottie animation in center
                    Lottie.asset(
                      LottieAnimation.welcomeAnimation, // Replace with your actual path
                      width: 140.w, // Adjust size as needed
                      height: 140.h,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
                4.hGap,
                TextWidget(
                  textContent: appLocalizations.hi,
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .bold28PrimaryColor!
                      .copyWith(color: const Color(0xFFB42B09)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


