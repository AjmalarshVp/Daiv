import 'dart:async';
import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/authentication/model/sign_in_res_model.dart';
import 'package:daiv/module/authentication/presentation/bloc/auth_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/common_widgets/otp_field/otp_field.dart';
import 'package:daiv/utils/common_widgets/otp_field/otp_field_style.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../utils/common_widgets/otp_field/otp_field_state.dart';

const platform = MethodChannel('otp_auto_read');

class OtpWidget extends StatefulWidget {
  const OtpWidget({
    super.key,
    required this.triggerEvent,
    required this.model,
    required this.phoneNumber,
    required this.countryCode,
    this.isInvalid = '',
    required this.remainingTime,
    this.isError = false,
  });

  final Function(AuthEvent event, {bool isReverse}) triggerEvent;
  final SignInResModel model;
  final int phoneNumber;
  final String isInvalid;
  final String countryCode;
  final ValueNotifier<int> remainingTime;
  final bool isError;

  @override
  State<OtpWidget> createState() => _OtpWidgetState();
}

class _OtpWidgetState extends State<OtpWidget> {
  late Timer timer;
  late OtpFieldStyle otpFieldStyle;
  String? _otp;
  bool _isVerified = false;
  final FocusNode focusNode = FocusNode();
  bool _isDisposed = false; // Track disposal state
  bool _isAutoFilled = false;
  bool isError = false;

  OtpFieldStyle normalStyle = OtpFieldStyle(
    defaultFieldBackgroundColor: Colors.white,
    activeFieldBackgroundColor: Colors.white,
    activeFieldBorderColor: const Color(0xffCD9738),
    filledFieldBorderColor: Colors.white,
    defaultFieldBorderColor: const Color(0xffACAEC3).withOpacity(0.3),
    filledFieldBackgroundColor: Colors.white,
    filledFieldBorderGradient: LinearGradient(
      colors: [
        const Color(0xffAE6F29).withOpacity(0.10),
        const Color(0xffF2CF66).withOpacity(0.39),
        const Color(0xffFFEAAE).withOpacity(0.75),
        const Color(0xffCD9738).withOpacity(0.100),
      ],
    ),
    textStyle: TextStyle(
      fontSize: 20.0,
      fontWeight: FontWeight.w500,
    ),
  );

  // OtpFieldStyle errorStyle = const OtpFieldStyle(
  //   activeFieldBorderColor: Colors.red,
  //   filledFieldBorderColor: Colors.red,
  //   defaultFieldBorderColor: Colors.red,
  //   fieldBorderWidth: 0.5,
  //   textStyle: TextStyle(
  //     fontSize: 20.0,
  //     color: Colors.red,
  //     fontWeight: FontWeight.w500,
  //   ),
  // );

  @override
  void initState() {
    super.initState();
    // otpFieldStyle = normalStyle;
    _initialize();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _isDisposed) {
        timer.cancel();
        return;
      }
      if (widget.remainingTime.value > 0) {
        widget.remainingTime.value--;
      } else {
        timer.cancel();
      }
    });
  }

  Future<void> _initialize() async {
    await _startListening();
  }

  @override
  void dispose() {
    _isDisposed = true; // Mark as disposed
    timer.cancel();
    focusNode.unfocus(); // Ensure focus is released
    focusNode.dispose();
    platform.setMethodCallHandler(null);
    super.dispose();
  }

  Future<void> _startListening() async {
    try {
      await platform.invokeMethod('startListening');
    } on PlatformException catch (e) {
      if (kDebugMode) print('Platform error: $e');
    }

    platform.setMethodCallHandler((call) async {
      if (call.method == "onOtpReceived" && mounted && !_isDisposed) {
        final String receivedOtp = call.arguments.toString();
        if (kDebugMode) print('Received OTP: $receivedOtp');
        setState(() {
          _otp = receivedOtp;
          _isAutoFilled = true;
        });

        if (_otp != null && _otp!.length == 4 && !_isVerified) {
          _isVerified = true;
          await Future.delayed(const Duration(milliseconds: 500));
          _verifyOtp(_otp!);
        }
      }
    });
  }

  void onAutoFillOtp(String autoOtp) {
    if (mounted) {
      setState(() {
        _otp = autoOtp;
        _isAutoFilled = true;
      });
    }
  }

  void _verifyOtp(String otp) {

    if (!_isDisposed) {
      widget.triggerEvent(
        VerifyOtpEvent(
          phoneNumber: widget.phoneNumber,
          otp: otp,
          isOldUser: widget.model.userExists,
          languageSelected: widget.model.languageCode,
        ),
        isReverse: false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isError) {
      Future.delayed(const Duration(milliseconds: 300), () {
        normalStyle = OtpFieldStyle(
          defaultFieldBackgroundColor: Colors.white,
          activeFieldBackgroundColor: Colors.white,
          activeFieldBorderColor: const Color(0xffCD9738),
          filledFieldBorderColor: widget.isError ? Colors.red : Colors.white,
          defaultFieldBorderColor: const Color(0xffACAEC3).withOpacity(0.3),
          filledFieldBackgroundColor: Colors.white,
          filledFieldBorderGradient: LinearGradient(
            colors: [
              const Color(0xffAE6F29).withOpacity(0.10),
              const Color(0xffF2CF66).withOpacity(0.39),
              const Color(0xffFFEAAE).withOpacity(0.75),
              const Color(0xffCD9738).withOpacity(0.100),
            ],
          ),
          textStyle: TextStyle(
            color: widget.isError ? Colors.red : Colors.black,
            fontSize: 20.0,
            fontWeight: FontWeight.w500,
          ),
        );
        setState(() {
          isError = true;
        });
      });
    } else {
      normalStyle = OtpFieldStyle(
        defaultFieldBackgroundColor: Colors.white,
        activeFieldBackgroundColor: Colors.white,
        activeFieldBorderColor: const Color(0xffCD9738),
        filledFieldBorderColor: Colors.white,
        defaultFieldBorderColor: const Color(0xffACAEC3).withOpacity(0.3),
        filledFieldBackgroundColor: Colors.white,
        filledFieldBorderGradient: LinearGradient(
          colors: [
            const Color(0xffAE6F29).withOpacity(0.10),
            const Color(0xffF2CF66).withOpacity(0.39),
            const Color(0xffFFEAAE).withOpacity(0.75),
            const Color(0xffCD9738).withOpacity(0.100),
          ],
        ),
        textStyle: TextStyle(
          color: Colors.black,
          fontSize: 20.0,
          fontWeight: FontWeight.w500,
        ),
      );
    }

    if (_isDisposed)
      return const SizedBox.shrink(); // Prevent build after disposal
    otpFieldStyle = normalStyle;
    final ThemeData themeData = Theme.of(context);
    final appLocalizations = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        10.hGap,
        TextWidget(
          textContent: appLocalizations.otpVerification,
          tStyle:
              themeData.extension<TextStyleThemeExtension>()!.bold16!.copyWith(
                    color: Colors.black,
                  ),
        ),
        (MediaQuery.of(context).size.height * 0.01).hGap,
        10.hGap,
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Row(
            children: [
              TextWidget(
                textContent: appLocalizations.enterOtpReceived(
                  widget.countryCode,
                  widget.phoneNumber,
                ),
                tStyle: themeData
                    .extension<TextStyleThemeExtension>()!
                    .regular13!
                    .copyWith(
                      color: const Color(0xff2C2C39),
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
        ),
        1.hGap,
        SizedBox(
          height: (widget.isInvalid.isNotEmpty) ? 110.h : 75.h,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              10.hGap,
              OtpField(
                key: _isAutoFilled
                    ? ValueKey(_otp)
                    : const ValueKey('otp_field'),
                preFilledValue: _otp,
                fieldWidth: 73.w,
                fieldHeight: 58.h,
                onSubmit: (text) async {
                  if (text.length == 4 && !_isDisposed) {
                    _isVerified = true;
                    await Future.delayed(const Duration(milliseconds: 500));
                    _verifyOtp(text);
                  }
                  setState(() {
                    _isAutoFilled = false;
                  });
                },
                onChange: (text) {
                  if (mounted && !_isDisposed) {
                    setState(() {
                      _otp = text;
                      _isVerified = false;
                    });

                    if (text.length == 4 && !_isVerified) {
                      _isVerified = true;
                      Future.delayed(const Duration(milliseconds: 300), () {
                        _verifyOtp(text);
                      });
                    }
                  }
                },
                otpFieldStyle: otpFieldStyle,
                maxLength: 4,
                showCursor: true,
                cursorColor: Colors.black,
                otpFieldDecoration: OtpFieldDecoration.defaultPinBoxDecoration,
                focusNode: focusNode,
              ),
              // if (widget.isInvalid.isNotEmpty && !_isVerified) ...[
              //   5.hGap,
              //   TextWidget(
              //     textContent: appLocalizations.invalidOtp,
              //     tStyle: themeData
              //         .extension<TextStyleThemeExtension>()!
              //         .regular14Red!
              //         .copyWith(fontWeight: FontWeight.w600),
              //   ),
              // ],
              // widget.isInvalid.isNotEmpty && widget.isError ?

              // Future.delayed(const Duration(milliseconds: 500), () {
              isError
                  ? TextWidget(
                      textContent: appLocalizations.invalidOtp,
                      tStyle: themeData
                          .extension<TextStyleThemeExtension>()!
                          .regular14Red!
                          .copyWith(fontWeight: FontWeight.w600),
                    )
                  : SizedBox()
              // })
            ],
          ),
        ),
        (MediaQuery.of(context).size.height * 0.03).hGap,
        ValueListenableBuilder<int>(
          valueListenable: widget.remainingTime,
          builder: (BuildContext context, value, Widget? child) {
            if (_isDisposed) return const SizedBox.shrink();
            String zero = value < 10 ? '0' : '';
            if (value > 0) {
              return Text.rich(
                style: themeData
                    .extension<TextStyleThemeExtension>()!
                    .regular12Grey!,
                TextSpan(
                  children: <TextSpan>[
                    TextSpan(text: appLocalizations.resendOtpIn),
                    TextSpan(text: ' $zero$value '),
                    const TextSpan(text: 'Sec'),
                  ],
                ),
              );
            } else {
              return GestureDetector(
                onTap: () {
                  if (!_isDisposed) {
                    widget.remainingTime.value = 30;
                    _isVerified = false;
                    widget.triggerEvent(
                      GetOtpEvent(
                        countryCode: widget.countryCode,
                        phoneNumber: widget.phoneNumber,
                      ),
                    );
                  }
                },
                child: TextWidget(
                  textContent: appLocalizations.resendOtp,
                  tStyle: themeData
                      .extension<TextStyleThemeExtension>()!
                      .semiBold12!
                      .copyWith(
                        color: const Color(0xffCD9738),
                        decoration: TextDecoration.underline,
                        decorationColor: const Color(0xffCD9738),
                      ),
                ),
              );
            }
          },
        ),
      ],
    );
  }
}
