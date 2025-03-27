import 'dart:async';
import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/ui_themes/theme.dart';
import '../../../../core/network/network_service.dart';
import '../../../../utils/common_widgets/otp_field/otp_field_state.dart';
import '../../data/domain/profile_repository_impl.dart';
import 'package:sms_autofill/sms_autofill.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../data/model/ph_otp_verify_model.dart';
import '../screens/bloc/edit_profile_bloc.dart';
import '../screens/bloc/edit_profile_event.dart';
import '../screens/bloc/edit_profile_state.dart';

import '../../../../utils/common_widgets/otp_field/otp_field.dart';
import '../../../../utils/common_widgets/otp_field/otp_field_style.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class VerifyOtpWidget extends StatefulWidget {
  const VerifyOtpWidget(
      {super.key,
      required this.phoneNumber,
      required this.countryCode,
      this.isInvalid = '',
      required this.remainingTime,
      required this.profileBloc});

  final String phoneNumber;
  final String isInvalid;
  final String countryCode;
  final ValueNotifier<int> remainingTime;
  final ProfileBloc profileBloc;

  @override
  State<VerifyOtpWidget> createState() => _VerifyOtpWidgetState();
}

class _VerifyOtpWidgetState extends State<VerifyOtpWidget>
    with CodeAutoFill {
  late Timer timer;
  late OtpFieldStyle otpFieldStyle;
  String _otp = '';
  final FocusNode focusNode = FocusNode();

  OtpFieldStyle normalStyle = OtpFieldStyle(
    activeFieldBorderColor: const Color(0xffCD9738),
    filledFieldBorderColor: const Color(0xffCD9738),
    defaultFieldBorderColor: const Color(0xffCD9738),
    filledFieldBorderGradient: LinearGradient(
      colors: [
        const Color(0xffAE6F29).withOpacity(0.10),
        const Color(0xffF2CF66).withOpacity(0.39),
        const Color(0xffFFEAAE).withOpacity(0.75),
        const Color(0xffCD9738).withOpacity(0.100),
      ],
    ),
    textStyle: const TextStyle(
      fontSize: 20.0,
      fontWeight: FontWeight.w500,
    ),
  );

  OtpFieldStyle errorStyle = const OtpFieldStyle(
    activeFieldBorderColor: Colors.red,
    filledFieldBorderColor: Colors.red,
    defaultFieldBorderColor: Colors.red,
    textStyle: TextStyle(
      fontSize: 20.0,
      color: Colors.red,
      fontWeight: FontWeight.w500,
    ),
  );

  bool invalidOtp = false;

  @override
  void initState() {
    super.initState();
    otpFieldStyle = normalStyle;
    _requestSmsPermissions();
    _startListening();

    listenForCode();

    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (widget.remainingTime.value != 0) {
        widget.remainingTime.value--;
      }
    });
  }

  @override
  void dispose() {
    timer.cancel();
    SmsAutoFill().unregisterListener();

    super.dispose();
  }

  void _startListening() async {
    await SmsAutoFill().listenForCode;
  }



  @override
  void codeUpdated() {
    if (code != null && code!.isNotEmpty) {
      setState(() {
        _otp = code!;
        print('Auto-detected OTP: $_otp');

        if (_otp.length == 4) {
          _verifyOtp(context);
        }
      });
    }
  }





  @override
  void listenForCode({String? smsCodeRegexPattern}) {
    SmsAutoFill().listenForCode();
  }


  Future<void> _sendOtp(BuildContext context) async {
    print("Sending OTP to ${widget.countryCode} ${widget.phoneNumber}");

    // Send OTP event through ProfileBloc
    context.read<ProfileBloc>().add(SendOtpEvent(
          countryCode: widget.countryCode,
          phoneNumber: widget.phoneNumber,
        ));
  }

  Future<void> _verifyOtp(BuildContext context) async {
    if (_otp.isNotEmpty) {
      print("Verifying OTP: $_otp");

      final verificationData = PhoneVerificationRequest(
        phoneNumber: widget.phoneNumber,
        otp: _otp,
        countryCode: '+91', // Modify this as needed
      );

      context.read<ProfileBloc>().add(VerifyPhoneEvent(verificationData));
    } else {
      print("OTP is empty. Please enter the OTP.");
    }
  }

  Future<void> _requestSmsPermissions() async {
    PermissionStatus status = await Permission.sms.status;

    if (!status.isGranted) {
      status = await Permission.sms.request();

      if (status.isGranted) {
        print("✅ SMS permission granted");
      } else {
        _showPermissionDialog();

        print("❌ SMS permission denied");
      }
    } else {
      print("✅ SMS permission already granted");
    }
  }


// Show a dialog if permission is denied
  void _showPermissionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Permission Required'),
        content: const Text(
            'SMS permission is required to auto-read OTP. Please enable it in settings.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              openAppSettings(); // Open app settings if denied
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: widget.profileBloc,
        ),
      ],
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          // Handle OTP verification success state
          // if (state is PhoneVerificationSuccessState) {
          //
          //   // ScaffoldMessenger.of(context).showSnackBar(
          //   //   const SnackBar(content: Text('OTP Verified!')),
          //   // );
          //   WidgetsBinding.instance.addPostFrameCallback((_) {
          //     ScaffoldMessenger.of(context).showSnackBar(
          //       const SnackBar(content: Text('OTP Verified!')),
          //     );
          //   });
          //   Navigator.pop(context);
          // }

          // Handle OTP verification error state
          if (state is PhoneVerificationErrorState) {
            invalidOtp = true;

            otpFieldStyle = errorStyle;

            // WidgetsBinding.instance.addPostFrameCallback((_) {
            //   ScaffoldMessenger.of(context).showSnackBar(
            //     SnackBar(
            //         content: Text(state.message)), // Show the error message
            //   );
            // });
          }

          // Return the main UI
          return Column(
            children: [
              TextWidget(
                textContent: appLocalization.otpVerification,
                tStyle: theme
                    .extension<TextStyleThemeExtension>()!
                    .bold22!
                    .copyWith(color: Colors.black),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerLeft,
                child: TextWidget(
                  textContent: '${appLocalization.enterOtp}${widget.countryCode} ${widget.phoneNumber}',
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .regular16Gray!
                      .copyWith(color: const Color(0xff2C2C39)),
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: SizedBox(
                  height: invalidOtp ? 85 : 70,
                  child: Column(
                    children: [
                      OtpField(
                        fieldWidth: 73,
                        fieldHeight: 56,
                        textInputAction: TextInputAction.done,
                        onSubmit: (text) {
                          if (text.isNotEmpty) {
                            _verifyOtp(context);
                          }
                        },
                        onChange: (text) {
                          _otp = text;
                          print("Entered OTP: $_otp");
                        },
                        otpFieldStyle: otpFieldStyle,
                        maxLength: 4,
                        showCursor: true,
                        cursorColor: Colors.black,
                        otpFieldDecoration:
                            OtpFieldDecoration.defaultPinBoxDecoration,
                        focusNode: focusNode,
                      ),
                      // if (widget.isInvalid.isNotEmpty) ...[
                      //   const SizedBox(height: 8),
                      if (invalidOtp)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextWidget(
                            textContent:appLocalization.invalidOtpPTA,
                            tStyle: theme
                                .extension<TextStyleThemeExtension>()!
                                .regular14Red!,
                          ),
                        ),
                      // ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ValueListenableBuilder<int>(
                valueListenable: widget.remainingTime,
                builder: (BuildContext context, value, Widget? child) {
                  String zero = value < 10 ? '0' : '';
                  if (value != 0) {
                    return Text.rich(
                      style: theme
                          .extension<TextStyleThemeExtension>()!
                          .regular12Grey!,
                      TextSpan(
                        children: <TextSpan>[
                          TextSpan(text: appLocalization.resendOtpIn),
                          TextSpan(text: ' $zero$value '),
                          const TextSpan(text: 'Sec'),
                        ],
                      ),
                    );
                  } else {
                    return GestureDetector(
                      onTap: () {
                        widget.remainingTime.value = 30;
                        _sendOtp(context);
                      },
                      child: TextWidget(
                        textContent: appLocalization.resendOtp,
                        tStyle: theme
                            .extension<TextStyleThemeExtension>()!
                            .semiBold12!
                            .copyWith(
                              color: const Color(0xffCD9738),
                            ),
                      ),
                    );
                  }
                },
              ),
              const SizedBox(height: 300),
            ],
          );
        },
      ),
    );
  }
}
