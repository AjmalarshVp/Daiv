import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/authentication/domain/auth_repository_impl.dart';
import 'package:daiv/module/authentication/presentation/bloc/auth_bloc.dart';
import 'package:daiv/module/registration/presentation/screens/arguments/registration_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class LoginSuccessScreen extends StatelessWidget {
  const LoginSuccessScreen({super.key, required this.args});

  final RegistrationScreenArgs args;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return CustomScaffold(
      appBar: CustomAppBar(title: ''),
      body: BlocProvider(
        create: (_) => AuthBloc(signInApi: AuthApiImpl())..add(GoToEvent()),
        child: BlocListener<AuthBloc, AuthState>(
            listener: (BuildContext context, AuthState state) {
              if (state is GoToState) {
                if (args.needRegister) {
                  context.push(Routes.registrationScreen,
                      extra: RegistrationScreenArgs(
                        phoneNumber: args.phoneNumber,
                        needRegister: args.needRegister,
                      ));
                } else {
                  context.go(
                    Routes.mainTab,
                  );
                }
              }
            },
            child: Center(
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  // Background Image
                  Container(
                    width: 300,
                    height: 300,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AssetsPath.signupSuccessBg2),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  20.hGap,
                  // Text on top
                  TextWidget(
                    textContent: appLocalizations.congratulationsVerifiySucces,
                    tStyle: theme
                        .extension<TextStyleThemeExtension>()!
                        .bold28PrimaryColor!
                        .copyWith(color: Colors.black),
                  ),
                ],
              ),
            )),
      ),
    );
  }
}
