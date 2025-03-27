import 'dart:async';
import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/authentication/model/sign_in_res_model.dart';
import 'package:daiv/module/authentication/presentation/bloc/auth_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/common_widgets/otp_field/otp_field.dart';
import 'package:daiv/utils/common_widgets/otp_field/otp_field_state.dart';
import 'package:daiv/utils/common_widgets/otp_field/otp_field_style.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:sms_autofill/sms_autofill.dart';
import 'package:permission_handler/permission_handler.dart';

class OtpWidget extends StatefulWidget {
  const OtpWidget(
      {super.key,
        required this.triggerEvent,
        required this.model,
        required this.phoneNumber,
        required this.countryCode,
        this.isInvalid = '',
        required this.remainingTime});
  final Function(AuthEvent event, {bool isReverse}) triggerEvent;
  final SignInResModel model;
  final int phoneNumber;
  final String isInvalid;
  final String countryCode;
  final ValueNotifier<int> remainingTime;

  @override
  State<OtpWidget> createState() => _OtpWidgetState();
}

class _OtpWidgetState extends State<OtpWidget> with CodeAutoFill {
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
    fieldBorderWidth: 0.5,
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

    _requestSmsPermissions(); // Request SMS permissions
    _startListening(); // Start listening for OTP

    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (widget.remainingTime.value != 0) {
        widget.remainingTime.value--;
      }
    });
  }

  @override
  void dispose() {
    if (kIsWeb) {
      BrowserContextMenu.enableContextMenu();
    }
    timer.cancel();
    SmsAutoFill().unregisterListener();
    super.dispose();
  }

  Future<void> _requestSmsPermissions() async {
    PermissionStatus smsStatus = await Permission.sms.status;

    if (!smsStatus.isGranted) {
      smsStatus = await Permission.sms.request();
    }

    if (!smsStatus.isGranted) {
      _showPermissionDialog(); // Show dialog if permission is denied
    } else {
      print("✅ SMS permission granted successfully!");
    }
  }


  void _startListening() async {
    print('🔎 Starting to listen for OTP...');

    await SmsAutoFill().unregisterListener(); // Unregister before registering
    await SmsAutoFill().listenForCode;
    print('🎉 Listening for OTP successfully started.');
  }

  /// AutoFill OTP Callback
  @override
  void codeUpdated() {
    print("📩 OTP auto-read triggered: $code");

    if (code != null && code!.isNotEmpty) {
      String extractedOtp = _extractOtpFromCode(code!);
      if (extractedOtp.isNotEmpty) {
        setState(() {
          _otp = extractedOtp;
          print('✅ Auto-detected OTP: $_otp');
        });

        if (_otp.length == 4) {
          _verifyOtp(_otp);
        }
      } else {
        print("⚠️ OTP not found in the expected format.");
      }
    }
  }

  String _extractOtpFromCode(String smsCode) {
    final startIndex = smsCode.indexOf('{');
    final endIndex = smsCode.indexOf('}');

    if (startIndex != -1 && endIndex != -1 && endIndex > startIndex) {
      return smsCode.substring(startIndex + 1, endIndex);
    }
    return '';
  }



  /// Show dialog if permission is denied
  void _showPermissionDialog() {
    print("⚠️ Showing permission denied dialog...");
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Permission Required'),
        content: const Text(
            'SMS permission is required to auto-read OTP. Please enable it in settings.'),
        actions: [
          TextButton(
            onPressed: () {
              print("❌ Permission denied. User canceled dialog.");
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              print("🔁 Opening app settings to grant permissions...");
              openAppSettings(); // Open app settings if denied
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  /// Verify OTP
  void _verifyOtp(String otp) {
    print("🔐 Verifying OTP: $otp");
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




  @override
  Widget build(BuildContext context) {
    if (widget.isInvalid != '') {
      otpFieldStyle = errorStyle;
    }
    final ThemeData themeData = Theme.of(context);
    final appLocalizations = AppLocalizations.of(context)!;
    return Column(
      children: [
        TextWidget(
          textContent: appLocalizations.otpVerification,
          tStyle:
          themeData.extension<TextStyleThemeExtension>()!.bold22!.copyWith(
            color: Colors.black,
          ),
        ),
        (MediaQuery.of(context).size.height * 0.02).hGap,
        Align(
          alignment: Alignment.centerLeft,
          child: TextWidget(
            textContent: appLocalizations.enterOtpReceived(
              widget.countryCode,
              widget.phoneNumber,
            ),
            tStyle: themeData
                .extension<TextStyleThemeExtension>()!
                .regular16Gray!
                .copyWith(
                color: const Color(0xff2C2C39),
                fontWeight: FontWeight.w700),
          ),
        ),
        10.hGap,
        Align(
          alignment: Alignment.centerLeft,
          child: SizedBox(
            height: (widget.isInvalid != '') ? 90.h : 75.h,
            child: Column(
              children: [
                OtpField(
                  fieldWidth: 73.w,
                  fieldHeight: 56.h,
                  textInputAction: TextInputAction.done,
                  onSubmit: (text) {
                    if (text.isNotEmpty) {
                      _verifyOtp(text);
                    }
                  },
                  onChange: (text) {
                    _otp = text;
                  },
                  otpFieldStyle: otpFieldStyle,
                  maxLength: 4,
                  showCursor: true,
                  cursorColor: Colors.black,
                  otpFieldDecoration:
                  OtpFieldDecoration.defaultPinBoxDecoration,
                  focusNode: focusNode,
                ),
                if (widget.isInvalid != '') ...[
                  5.hGap,
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextWidget(
                      textContent: appLocalizations.invalidOtp,
                      tStyle: themeData
                          .extension<TextStyleThemeExtension>()!
                          .regular14Red!
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                ]
              ],
            ),
          ),
        ),
        (MediaQuery.of(context).size.height * 0.03).hGap,
        ValueListenableBuilder<int>(
          valueListenable: widget.remainingTime,
          builder: (BuildContext context, value, Widget? child) {
            String zero = value < 10 ? '0' : '';
            if (value != 0) {
              return Text.rich(
                style: themeData
                    .extension<TextStyleThemeExtension>()!
                    .regular12Grey!,
                TextSpan(
                  children: <TextSpan>[
                    TextSpan(
                      text: appLocalizations.resendOtpIn,
                    ),
                    TextSpan(
                      text: ' $zero$value ',
                    ),
                    const TextSpan(
                      text: 'Sec',
                    ),
                  ],
                ),
              );
            } else {
              return GestureDetector(
                onTap: () {
                  widget.remainingTime.value = 30;
                  widget.triggerEvent(
                    GetOtpEvent(
                      countryCode: widget.countryCode,
                      phoneNumber: widget.phoneNumber,
                    ),
                  );
                },
                child: TextWidget(
                  textContent: appLocalizations.resendOtp,
                  tStyle: themeData
                      .extension<TextStyleThemeExtension>()!
                      .semiBold12!
                      .copyWith(
                      color: const Color(0xffCD9738),
                      decoration: TextDecoration.underline,
                      decorationColor: const Color(0xffCD9738)),
                ),
              );
            }
          },
        )
      ],
    );
  }
}
