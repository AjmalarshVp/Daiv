import 'package:daiv/common_import.dart';
import 'package:daiv/module/authentication/domain/auth_repository_impl.dart';
import 'package:daiv/module/authentication/presentation/bloc/auth_bloc.dart';
import 'package:daiv/module/authentication/presentation/widgets/auth_widget.dart';
import 'package:daiv/module/authentication/presentation/widgets/otp_widget.dart';
import 'package:daiv/module/registration/presentation/screens/arguments/registration_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AuthenticationScreen extends StatefulWidget {
  const AuthenticationScreen({super.key});

  @override
  State<AuthenticationScreen> createState() => _AuthenticationScreenState();
}

class _AuthenticationScreenState extends State<AuthenticationScreen> {
  final AuthBloc _bloc = AuthBloc(signInApi: AuthApiImpl())
    ..add(InitiateAuthEvent());
  final ValueNotifier<int> otpTimeRemaining = ValueNotifier<int>(30);

  // ValueNotifier<int> otpTimeRemaining = ValueNotifier<int>(30);
  late Widget loadingChild;

  final ValueNotifier<bool> backArrow = ValueNotifier<bool>(true);

  bool isSuccess = false;
  AuthState? _previousState;

  @override
  void initState() {
    super.initState();
    loadingChild = AuthWidget(
      triggerEvent: _triggerNewEvent,
      authBloc: _bloc,
    );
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
    final AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return BlocProvider.value(
      // create: (_) => _bloc,
      value: _bloc,
      child: CustomScaffold(
        isLoginBg: true,
        // backgroundColor: Colors.white,
        resizeToAvoidBottomInset: false,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(50.0),
          child: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              return CustomAppBar(
                title: '',
                leading: true,
                leadingWidth: 100,
                leadingWidget: Row(
                  children: [
                    20.wGap,
                    Container(
                      height: 55,
                      width: 50,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          gradient: LinearGradient(colors: [
                            Colors.white.withOpacity(0.1),
                            const Color(0xffF3CFC8).withOpacity(0.8),

                            // Color(0xffF3CFC8)
                          ])),
                      child: CustomSvgIcons(
                        onTap: () {
                          otpTimeRemaining.value = 30;
                          // otpTimeRemaining = ValueNotifier<int>(30);
                          if (state is AuthLogInState) {
                            context.pop();
                            // context.pop();
                          } else {
                            _triggerNewEvent(InitiateAuthEvent());
                          }
                        },
                        icon: SvgIcons.auth_backarrow,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              children: [
                90.hGap,
                Image.asset(
                  AssetsPath.daivLogo,
                  height: 100.h,
                  width: 100.w,
                ),
                10.hGap,
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  height: MediaQuery.of(context).size.height * 0.61,
                  child: BlocConsumer<AuthBloc, AuthState>(
                    builder: (BuildContext context, state) {

                      if (state is AuthLogInState) {
                        return loadingChild = AuthWidget(
                          triggerEvent: _triggerNewEvent,
                          authBloc: _bloc,
                        );
                      } else if (state is AuthOtpState) {
                        return loadingChild = OtpWidget(
                          triggerEvent: _triggerNewEvent,
                          model: state.data,
                          phoneNumber: state.phoneNumber,
                          countryCode: state.countryCode,
                          remainingTime: otpTimeRemaining,
                        );
                      } else if (state is InvalidOtp &&
                          _previousState is! VerificationSuccessState) {

                        print("......$_previousState.....wrong.......");
                        print("......$isSuccess.....wrong.......");
                        print("......$isSuccess.....wrong.......");
                        print("...........wrong.......");
                        return loadingChild = OtpWidget(
                          triggerEvent: _triggerNewEvent,
                          model: state.data,
                          phoneNumber: state.phoneNumber,
                          isInvalid: appLocalizations.invalidOtp,
                          countryCode: state.countryCode,
                          remainingTime: otpTimeRemaining,
                          isError: true,
                        );
                      } else {
                        return loadingChild;
                      }
                    },
                    listenWhen: (previousState, currentState) {
                      _previousState=previousState;
                      return true;
                    },
                    listener: (BuildContext context, AuthState state) {
                      //
                      // _previousState = state;
                      if (state is VerificationSuccessState) {
                        isSuccess = true;
                        if (!state.isOldUser) {
                          context.push(Routes.registrationScreen,
                              extra: RegistrationScreenArgs(
                                phoneNumber: state.phoneNumber,
                                needRegister: !state.isOldUser,
                              ));
                        } else {
                          context.go(
                            Routes.loginSuccessScreen,
                            extra: RegistrationScreenArgs(
                              phoneNumber: state.phoneNumber,
                              needRegister: !state.isOldUser,
                            ),
                          );
                          // context.go(Routes.loginSuccessScreen);
                        }
                      }

                      if (state is GetOtpErrorState) {
                        CustomSnackBar(
                                context: context, message: state.errorMessage)
                            .showError();
                      }
                    },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
