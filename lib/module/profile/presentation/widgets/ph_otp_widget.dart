import 'dart:async';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/ui_themes/theme.dart';
import '../../../../core/network/network_service.dart';
import '../../../../utils/common_widgets/otp_field/otp_field_state.dart';
import '../../data/domain/aa_profile_repository_impl.dart';

import '../../data/model/ph_otp_verify_model.dart';
import '../screens/bloc/edit_profile_bloc.dart';
import '../screens/bloc/edit_profile_event.dart';
import '../screens/bloc/edit_profile_state.dart';


import '../../../../utils/common_widgets/otp_field/otp_field.dart';
import '../../../../utils/common_widgets/otp_field/otp_field_style.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';

class VerifyOtpWidget extends StatefulWidget {
  const VerifyOtpWidget({
    super.key,
    required this.phoneNumber,
    required this.countryCode,
    this.isInvalid = '',
    required this.remainingTime,
  });

  final String phoneNumber;
  final String isInvalid;
  final String countryCode;
  final ValueNotifier<int> remainingTime;

  @override
  State<VerifyOtpWidget> createState() => _VerifyOtpWidgetState();
}

class _VerifyOtpWidgetState extends State<VerifyOtpWidget> {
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

  @override
  void initState() {
    super.initState();
    otpFieldStyle = normalStyle;

    // Focus OTP field after 200ms
    // Future.delayed(const Duration(milliseconds: 200), () {
    //   focusNode.requestFocus();
    // });

    // Start OTP timer
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (widget.remainingTime.value != 0) {
        widget.remainingTime.value--;
      }
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  Future<void> _sendOtp(BuildContext context) async {
    print("Sending OTP to ${widget.countryCode} ${widget.phoneNumber}");
    context.read<PhOtpSentBloc>().add(SendOtp(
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
        countryCode: '+91',
      );

      context.read<PhoneVerificationBloc>().add(
            VerifyPhone(verificationData),
          );
    } else {
      print("OTP is empty. Please enter the OTP.");
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);

    return MultiBlocProvider(
        providers: [
          BlocProvider<PhOtpSentBloc>(
            create: (context) => PhOtpSentBloc(
              PhOtpSentRepository(),
            ),
          ),
          BlocProvider<PhoneVerificationBloc>(
            create: (context) => PhoneVerificationBloc(
              PhoneVerificationRepository(),
            ),
          ),
        ],
        child: BlocBuilder<PhOtpSentBloc, PhOtpSentState>(
            builder: (context, phOtpState) {
          // Access PhOtpSentBloc state here
          return BlocBuilder<PhoneVerificationBloc, PhoneVerificationState>(
              builder: (context, phoneVerificationState) {
            if (phoneVerificationState is PhoneVerificationSuccessState) {
              // OTP verification succeeded, close the widget and show success message
              WidgetsBinding.instance.addPostFrameCallback((_) {
                Navigator.pop(context); // Close the widget
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('OTP Verified!')),
                );
              });
            } else if (phoneVerificationState is PhoneVerificationErrorState) {
              // Handle failure case if needed
              WidgetsBinding.instance.addPostFrameCallback((_) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(phoneVerificationState.message)),
                );
              });
            }
            // Access PhoneVerificationBloc state here
            return Column(
              children: [
                TextWidget(
                  textContent: 'OTP Verification',
                  tStyle: theme
                      .extension<TextStyleThemeExtension>()!
                      .bold22!
                      .copyWith(color: Colors.black),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextWidget(
                    textContent:
                        'Enter OTP received on ${widget.countryCode} ${widget.phoneNumber}',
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
                    height: (widget.isInvalid.isNotEmpty) ? 85 : 70,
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
                        if (widget.isInvalid.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextWidget(
                              textContent: 'Invalid OTP. Please try again.',
                              tStyle: theme
                                  .extension<TextStyleThemeExtension>()!
                                  .regular14Red!,
                            ),
                          ),
                        ],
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
                            const TextSpan(text: 'Resend OTP in'),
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
                          textContent: 'Resend OTP',
                          tStyle: theme
                              .extension<TextStyleThemeExtension>()!
                              .semiBold12!
                              .copyWith(
                                color: const Color(0xffCD9738),

                                // decoration: TextDecoration.underline,
                              ),
                        ),
                      );
                    }
                  },
                ),
                const SizedBox(height: 300),
              ],
            );
          });
        }));
  }
}
