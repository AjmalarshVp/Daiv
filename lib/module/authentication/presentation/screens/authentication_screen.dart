import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/authentication/domain/auth_repository_impl.dart';
import 'package:daiv/module/authentication/presentation/bloc/auth_bloc.dart';
import 'package:daiv/module/authentication/presentation/widgets/auth_widget.dart';
import 'package:daiv/module/authentication/presentation/widgets/otp_widget.dart';
import 'package:daiv/module/registration/presentation/screens/arguments/registration_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

class AuthenticationScreen extends StatefulWidget {
  const AuthenticationScreen({super.key});

  @override
  State<AuthenticationScreen> createState() => _AuthenticationScreenState();
}

class _AuthenticationScreenState extends State<AuthenticationScreen> {
  late AuthBloc _bloc;
  final ValueNotifier<int> otpTimeRemaining = ValueNotifier<int>(30);
  late Widget loadingChild;

  final ValueNotifier<bool> backArrow = ValueNotifier<bool>(true);

  @override
  void initState() {
    super.initState();
    loadingChild = AuthWidget(
      triggerEvent: _triggerNewEvent,
    );
    _bloc = AuthBloc(signInApi: AuthApiImpl())..add(InitiateAuthEvent());
  }

  @override
  void dispose() {
    backArrow.dispose();
    otpTimeRemaining.dispose();
    super.dispose();
  }

  void _triggerNewEvent(AuthEvent event, {bool isReverse = false}) {
    _bloc.add(event);
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return BlocProvider(
      create: (_) => _bloc,
      child: CustomScaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: false,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(50.0),
          child: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              return CustomAppBar(
                title: '',
                leading: false,
                leadingWidget: Padding(
                  padding: const EdgeInsets.only(left: 25.0),
                  child: Row(
                    children: [
                      CustomSvgIcons(
                        onTap: () {
                          if (state is AuthLogInState) {
                            context.pop();
                            context.pop();
                          } else {
                            _triggerNewEvent(InitiateAuthEvent());
                          }
                        },
                        icon: SvgIcons.backArrowIcon,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                AssetsPath.signUpCover,
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                children: [
                  100.hGap,
                  Image.asset(
                    AssetsPath.daivLogo,
                    width: 100.w,
                    height: 100.h,
                    fit: BoxFit.fill,
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    height: MediaQuery.of(context).size.height * 0.61,
                    child: BlocConsumer<AuthBloc, AuthState>(
                      builder: (BuildContext context, state) {
                        if (state is AuthLogInState) {
                          return loadingChild = AuthWidget(
                            triggerEvent: _triggerNewEvent,
                          );
                        } else if (state is AuthOtpState) {
                          return loadingChild = OtpWidget(
                            triggerEvent: _triggerNewEvent,
                            model: state.data,
                            phoneNumber: state.phoneNumber,
                            countryCode: state.countryCode,
                            remainingTime: otpTimeRemaining,
                          );
                        } else if (state is InvalidOtp) {
                          return loadingChild = OtpWidget(
                            triggerEvent: _triggerNewEvent,
                            model: state.data,
                            phoneNumber: state.phoneNumber,
                            isInvalid: state.otp,
                            countryCode: state.countryCode,
                            remainingTime: otpTimeRemaining,
                          );
                        } else {
                          return loadingChild;
                        }
                      },
                      listener: (BuildContext context, AuthState state) {
                        if (state is VerificationSuccessState) {
                          if (state.isOldUser) {
                            // context.go(Routes.mainTab);
                            context.push(Routes.loginSuccessScreen);
                          } else {
                            context.push(Routes.registrationScreen,
                                extra: RegistrationScreenArgs(
                                    phoneNumber: state.phoneNumber));
                          }
                        } else if (state is TryAgainState) {
                          // CustomSnackBar(
                          //         context: context, message: state.errorMessage)
                          //     .showError();
                        }
                        if (state is OtpSendingState) {
                          // CustomProgressDialog.show(
                          //     context, appLocalizations.otpSending);
                        }
                        if (state is OtpVerifyingState) {
                          // CustomProgressDialog.show(
                          //     context, appLocalizations.otpSending);
                        }
                      },
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
