import 'package:country_code_picker/country_code_picker.dart';
import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/authentication/presentation/bloc/auth_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AuthWidget extends StatefulWidget {
  const AuthWidget(
      {super.key, required this.triggerEvent, required this.authBloc});

  final void Function(AuthEvent event) triggerEvent;
  final AuthBloc authBloc;

  @override
  State<AuthWidget> createState() => _AuthWidgetState();
}

class _AuthWidgetState extends State<AuthWidget> {
  final TextEditingController _controller = TextEditingController();
  final ValueNotifier<String> countryCode = ValueNotifier<String>('+91');
  final FocusNode phoneNumberFocusNode = FocusNode();
  final ValueNotifier<int> effect = ValueNotifier<int>(0);

  @override
  void dispose() {
    _controller.dispose();
    countryCode.dispose();
    phoneNumberFocusNode.dispose();
    effect.dispose();
    super.dispose();
  }

  Future<void> _requestSmsPermissions() async {
    try {
      PermissionStatus smsStatus = await Permission.sms.status;
      if (!smsStatus.isGranted) {
        smsStatus = await Permission.sms.request();
      }

      if (smsStatus.isGranted) {
        if (_controller.text.length < 10) {
          effect.value = 2;
        } else {
          effect.value = 3;
          widget.triggerEvent(
            GetOtpEvent(
              countryCode: countryCode.value,
              phoneNumber: int.parse(_controller.text),
            ),
          );
        }
      } else {
        if (_controller.text.length < 10) {
          effect.value = 2;
        } else {
          effect.value = 3;
          widget.triggerEvent(
            GetOtpEvent(
              countryCode: countryCode.value,
              phoneNumber: int.parse(_controller.text),
            ),
          );
        }
      }
    } catch (e) {
      if (kDebugMode) print('SMS Permission Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return BlocProvider.value(
      value: widget.authBloc,
      child: BlocListener<AuthBloc, AuthState>(
        listener: (BuildContext context, AuthState state) {
          if (state is GetOtpErrorState) {
            effect.value = 1;
          }
        },
        child: Column(
          children: [
            Text(
              '${appLocalizations.signup} / ${appLocalizations.login}',
              style:
                  theme.extension<TextStyleThemeExtension>()!.bold22?.copyWith(
                        color: Colors.black,
                    fontFamily:
                    'Cabinet Grotesk',
                      ),
            ),
            38.hGap,
            Align(
              alignment: Alignment.centerLeft,
              child: TextWidget(
                textContent: "${appLocalizations.enterYourPhoneNumber}*",
                tStyle: const TextStyle(
                    color: Color(0xff2C2C39),
                    fontSize: 14,
                    fontFamily:
                    'Cabinet Grotesk',
                    fontWeight: FontWeight.w700),
              ),
            ),
            10.hGap,
            ValueListenableBuilder(
              valueListenable: effect,
              builder: (BuildContext context, value, Widget? child) {
                return Column(
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        gradient: (value != 0)
                            ? LinearGradient(
                                colors: [
                                  const Color(0xffAE6F29).withOpacity(0.10),
                                  const Color(0xffF2CF66).withOpacity(0.39),
                                  const Color(0xffFFEAAE).withOpacity(0.75),
                                  const Color(0xffCD9738).withOpacity(0.100),
                                ],
                              )
                            : null,
                      ),
                      child: Container(
                        margin: const EdgeInsets.all(1.8),
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: (value == 0)
                                ? theme.disabledColor
                                : (value != 1)
                                    ? Colors.red
                                    : Colors.transparent,
                          ),
                        ),
                        child: Row(
                          children: [
                            IgnorePointer(
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width * 0.35,
                                height:
                                    MediaQuery.of(context).size.height * 0.05,
                                child: CountryCodePicker(
                                  padding: EdgeInsets.only(right: 0.w),
                                  textStyle: theme
                                      .extension<TextStyleThemeExtension>()!
                                      .semiBold16!
                                      .copyWith(
                                        color: const Color(0xff020101),
                                      ),
                                  onChanged: (code) {
                                    countryCode.value = code.dialCode ?? '+91';
                                  },
                                  flagWidth: 23,
                                  initialSelection: 'In',
                                  hideSearch: true,
                                  showCountryOnly: false,
                                  alignLeft: false,
                                  showDropDownButton: true,
                                  dialogBackgroundColor: Colors.black,
                                  dialogTextStyle: const TextStyle(
                                    color: Colors.white,
                                  ),
                                  closeIcon: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                  ),
                                  barrierColor: Colors.black.withOpacity(0.20),
                                  boxDecoration:
                                      BoxDecoration(boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black,
                                    ),
                                  ], borderRadius: BorderRadius.circular(12)),
                                  dialogSize: Size(
                                      (MediaQuery.of(context).size.width * 0.4),
                                      MediaQuery.of(context).size.height * 0.4),
                                ),
                              ),
                            ),
                            Container(
                              height: 20.h,
                              width: 1.w,
                              color: theme.dividerTheme.color,
                            ),
                            Container(
                              height: 30.h,
                              width: 160.w,
                              padding: const EdgeInsets.only(bottom: 10.0),
                              child: TextField(
                                enableInteractiveSelection: false,
                                onChanged: (number) {
                                  if (number.length < 10) {
                                    effect.value = 0;
                                  } else if (number.length == 10) {
                                    effect.value = 1;
                                    phoneNumberFocusNode.unfocus();
                                  }
                                },
                                decoration: const InputDecoration(
                                  filled: true,
                                  fillColor: Colors.transparent,
                                  border: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  errorBorder: InputBorder.none,
                                ),
                                cursorColor: Colors.black,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 4,
                                ),
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(10),
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                keyboardType: TextInputType.phone,
                                controller: _controller,
                                focusNode: phoneNumberFocusNode,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    20.hGap,
                    CommonElevatedButton(
                      onPressed: () {
                        _requestSmsPermissions();
                      },
                      label: appLocalizations.generateOTP,
                      isLoading: value == 3,
                      isDisable: (value == 0 || value == 2) ? true : false,
                    ),
                    10.hGap,
                    TextButton(
                      onPressed: () {
                        AuthService.setLoginStatus(false);
                        context.push(Routes.mainTab);
                      },
                      child: Column(
                        children: [
                          Text(
                            appLocalizations.doItLater,
                            style: theme
                                .extension<TextStyleThemeExtension>()!
                                .bold14!
                                .copyWith(
                                  color: const Color(0xff8C5E26),
                                  fontSize: 15,
                                  // decoration: TextDecoration.underline,
                                  // decorationColor: Color(0xff8C5E26),
                                ),
                          ),
                          Container(
                            height: 1.w,
                            width: 76.w,
                            color: const Color(0xff8C5E26),
                          )
                        ],
                      ),
                    )
                  ],
                );
              },
            ),
            const Spacer(),
            // 100.hGap,
            // const TextWidget(
            //   textContent: '-Or Login with-',
            //   tStyle: TextStyle(
            //       color: Color(0xff8D8E9F),
            //       fontSize: 12,
            //       fontWeight: FontWeight.w400),
            // ),
            // (MediaQuery.of(context).size.height * 0.01).hGap,
            // SizedBox(
            //   height: MediaQuery.of(context).size.height * 0.1,
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.center,
            //     children: [
            //       CustomSvgIcons(
            //         height: 40,
            //         icon: SvgIcons.appleIcon,
            //       ),
            //       (MediaQuery.of(context).size.width * 0.1).wGap,
            //       CustomSvgIcons(
            //         height: 40,
            //         icon: SvgIcons.googleIcon,
            //       ),
            //     ],
            //   ),
            // ),
            // (MediaQuery.of(context).size.height * 0.02).hGap,
            Text(
              appLocalizations.byContinuingYouAgreeToOur,
              style: theme
                  .extension<TextStyleThemeExtension>()!
                  .regular14lightGrey
                  ?.copyWith(
                    fontSize: 12,
                  ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () => context.push(Routes.termsAndCondition),
                  child: Text(
                    appLocalizations.termsConditions,
                    style: theme
                        .extension<TextStyleThemeExtension>()!
                        .bold14
                        ?.copyWith(
                          fontSize: 10,
                          decoration: TextDecoration.underline,
                        ),
                  ),
                ),
                10.wGap,
                Text(
                  '|',
                  style: theme
                      .extension<TextStyleThemeExtension>()!
                      .bold14
                      ?.copyWith(
                        fontSize: 10,
                      ),
                ),
                10.wGap,
                GestureDetector(
                  onTap: () => context.push(Routes.privacyPolicy),
                  child: Text(
                    appLocalizations.privacyPolicy,
                    style: theme
                        .extension<TextStyleThemeExtension>()!
                        .bold14
                        ?.copyWith(
                          fontSize: 10,
                          decoration: TextDecoration.underline,
                        ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
