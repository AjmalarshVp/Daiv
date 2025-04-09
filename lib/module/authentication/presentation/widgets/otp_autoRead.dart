//
//
//
// // with out premmisonls
//
// import 'dart:async';
// import 'package:daiv/common_import.dart';
// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/module/authentication/model/sign_in_res_model.dart';
// import 'package:daiv/module/authentication/presentation/bloc/auth_bloc.dart';
// import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
// import 'package:daiv/utils/common_widgets/otp_field/otp_field.dart';
// import 'package:daiv/utils/common_widgets/otp_field/otp_field_style.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:sms_autofill/sms_autofill.dart';
// import '../../../../utils/common_widgets/otp_field/otp_field_state.dart';
// import 'package:smart_auth/smart_auth.dart';
//
// // const platform = MethodChannel('otp_auto_read');
//
// class OtpWidget extends StatefulWidget {
//   const OtpWidget({
//     super.key,
//     required this.triggerEvent,
//     required this.model,
//     required this.phoneNumber,
//     required this.countryCode,
//     this.isInvalid = '',
//     required this.remainingTime,
//   });
//   final Function(AuthEvent event, {bool isReverse}) triggerEvent;
//   final SignInResModel model;
//   final int phoneNumber;
//   final String isInvalid;
//   final String countryCode;
//   final ValueNotifier<int> remainingTime;
//
//   @override
//   State<OtpWidget> createState() => _OtpWidgetState();
// }
//
// class _OtpWidgetState extends State<OtpWidget> with CodeAutoFill {
//   late Timer timer;
//   late OtpFieldStyle otpFieldStyle;
//   String? _otp;
//   bool _isVerified = false;
//   final FocusNode focusNode = FocusNode();
//   bool _isDisposed = false; // Track disposal state
//   bool _isAutoFilled = false;
//
//   OtpFieldStyle normalStyle = OtpFieldStyle(
//     activeFieldBorderColor: const Color(0xffCD9738),
//     filledFieldBorderColor: const Color(0xffCD9738),
//     defaultFieldBorderColor: const Color(0xffCD9738),
//     filledFieldBorderGradient: LinearGradient(
//       colors: [
//         const Color(0xffAE6F29).withOpacity(0.10),
//         const Color(0xffF2CF66).withOpacity(0.39),
//         const Color(0xffFFEAAE).withOpacity(0.75),
//         const Color(0xffCD9738).withOpacity(0.100),
//       ],
//     ),
//     textStyle: const TextStyle(
//       fontSize: 20.0,
//       fontWeight: FontWeight.w500,
//     ),
//   );
//
//   OtpFieldStyle errorStyle = const OtpFieldStyle(
//     activeFieldBorderColor: Colors.red,
//     filledFieldBorderColor: Colors.red,
//     defaultFieldBorderColor: Colors.red,
//     fieldBorderWidth: 0.5,
//     textStyle: TextStyle(
//       fontSize: 20.0,
//       color: Colors.red,
//       fontWeight: FontWeight.w500,
//     ),
//   );
//
//   @override
//   void initState() {
//     super.initState();
//     print('OtpWidget initState called');
//     otpFieldStyle = normalStyle;
//     listenForCode(); // sms_autofill start
//     print('Started listening for code...');
//     _startTimer();
//     getSignature();
//   }
//
//   @override
//   void dispose() {
//     print('OtpWidget dispose called');
//     _isDisposed = true;
//     cancel(); // Stop sms_autofill listener
//     timer.cancel();
//     focusNode.unfocus();
//     focusNode.dispose();
//     super.dispose();
//   }
//
//
//   void getSignature() async {
//     final smartAuth = SmartAuth.instance;
//     final signature = await smartAuth.getAppSignature();
//     debugPrint('App Signature: $signature');
//   }
//
//
//
//
//   @override
//   void codeUpdated() async {
//     if (!mounted) {
//       print('codeUpdated called but widget is not mounted.');
//       return;
//     }
//
//     final String receivedOtp = code ?? '';
//     print('codeUpdated() triggered. Received OTP: $receivedOtp');
//
//     setState(() {
//       _otp = receivedOtp;
//       _isAutoFilled = true;
//     });
//
//     if (_otp != null && _otp!.length == 4 && !_isVerified) {
//       _isVerified = true;
//       print('OTP is valid. Verifying after short delay...');
//       await Future.delayed(const Duration(milliseconds: 500));
//       _verifyOtp(_otp!);
//     } else {
//       print('OTP not valid or already verified');
//     }
//   }
//
//   void onAutoFillOtp(String autoOtp) {
//     if (!mounted) return;
//     setState(() {
//       _otp = autoOtp;
//       _isAutoFilled = true;
//     });
//   }
//   void _startTimer() {
//     print('Starting countdown timer...');
//     timer = Timer.periodic(const Duration(seconds: 1), (_) {
//       if (!mounted || _isDisposed) {
//         print('Timer cancelled. Widget unmounted or disposed.');
//         timer.cancel();
//         return;
//       }
//       if (widget.remainingTime.value > 0) {
//         widget.remainingTime.value--;
//       } else {
//         print('Timer reached 0, cancelling.');
//         timer.cancel();
//       }
//     });
//   }
//
//
//   void _verifyOtp(String otp) {
//     if (!_isDisposed) {
//       widget.triggerEvent(
//         VerifyOtpEvent(
//           phoneNumber: widget.phoneNumber,
//           otp: otp,
//           isOldUser: widget.model.userExists,
//           languageSelected: widget.model.languageCode,
//         ),
//         isReverse: false,
//       );
//     }
//     else {
//       print('_verifyOtp aborted: widget is disposed');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (_isDisposed)
//       return const SizedBox.shrink(); // Prevent build after disposal
//     otpFieldStyle =
//     (widget.isInvalid != '' && !_isVerified) ? errorStyle : normalStyle;
//     final ThemeData themeData = Theme.of(context);
//     final appLocalizations = AppLocalizations.of(context)!;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextWidget(
//           textContent: appLocalizations.otpVerification,
//           tStyle:
//           themeData.extension<TextStyleThemeExtension>()!.bold22!.copyWith(
//             color: Colors.black,
//           ),
//         ),
//         (MediaQuery.of(context).size.height * 0.02).hGap,
//         TextWidget(
//           textContent: appLocalizations.enterOtpReceived(
//             widget.countryCode,
//             widget.phoneNumber,
//           ),
//           tStyle: themeData
//               .extension<TextStyleThemeExtension>()!
//               .regular16Gray!
//               .copyWith(
//             color: const Color(0xff2C2C39),
//             fontWeight: FontWeight.w700,
//           ),
//         ),
//         10.hGap,
//         SizedBox(
//           height: (widget.isInvalid != '' && !_isVerified) ? 90.h : 75.h,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               OtpField(
//                 key: _isAutoFilled
//                     ? ValueKey(_otp)
//                     : const ValueKey('otp_field'),
//                 preFilledValue: _otp,
//                 fieldWidth: 73.w,
//                 fieldHeight: 56.h,
//                 onSubmit: (text) async {
//                   print('onSubmit called with text: $text');
//
//                   if (text.length == 4 && !_isDisposed) {
//                     _isVerified = true;
//                     await Future.delayed(const Duration(milliseconds: 500));
//                     _verifyOtp(text);
//                   }
//                   setState(() {
//                     _isAutoFilled = false;
//                   });
//                 },
//                 onChange: (text) {
//                   print('OTP field changed: $text');
//
//                   if (mounted && !_isDisposed) {
//                     setState(() {
//                       _otp = text;
//                       _isVerified = false;
//                     });
//
//                     if (text.length == 4 && !_isVerified) {
//                       _isVerified = true;
//                       print('OTP entered manually and is complete. Verifying...');
//
//                       Future.delayed(const Duration(milliseconds: 300), () {
//                         _verifyOtp(text);
//                       });
//                     }
//                   }
//                 },
//                 otpFieldStyle: otpFieldStyle,
//                 maxLength: 4,
//                 showCursor: true,
//                 cursorColor: Colors.black,
//                 otpFieldDecoration: OtpFieldDecoration.defaultPinBoxDecoration,
//                 focusNode: focusNode,
//               ),
//               if (widget.isInvalid != '' && !_isVerified) ...[
//                 5.hGap,
//                 TextWidget(
//                   textContent: appLocalizations.invalidOtp,
//                   tStyle: themeData
//                       .extension<TextStyleThemeExtension>()!
//                       .regular14Red!
//                       .copyWith(fontWeight: FontWeight.w600),
//                 ),
//               ],
//             ],
//           ),
//         ),
//         (MediaQuery.of(context).size.height * 0.03).hGap,
//         ValueListenableBuilder<int>(
//           valueListenable: widget.remainingTime,
//           builder: (BuildContext context, value, Widget? child) {
//             if (_isDisposed) return const SizedBox.shrink();
//             String zero = value < 10 ? '0' : '';
//             if (value > 0) {
//               return Text.rich(
//                 style: themeData
//                     .extension<TextStyleThemeExtension>()!
//                     .regular12Grey!,
//                 TextSpan(
//                   children: <TextSpan>[
//                     TextSpan(text: appLocalizations.resendOtpIn),
//                     TextSpan(text: ' $zero$value '),
//                     const TextSpan(text: 'Sec'),
//                   ],
//                 ),
//               );
//             } else {
//               return GestureDetector(
//                 onTap: () {
//                   if (!_isDisposed) {
//                     widget.remainingTime.value = 30;
//                     _isVerified = false;
//                     widget.triggerEvent(
//                       GetOtpEvent(
//                         countryCode: widget.countryCode,
//                         phoneNumber: widget.phoneNumber,
//                       ),
//                     );
//                   }
//                 },
//                 child: TextWidget(
//                   textContent: appLocalizations.resendOtp,
//                   tStyle: themeData
//                       .extension<TextStyleThemeExtension>()!
//                       .semiBold12!
//                       .copyWith(
//                     color: const Color(0xffCD9738),
//                     decoration: TextDecoration.underline,
//                     decorationColor: const Color(0xffCD9738),
//                   ),
//                 ),
//               );
//             }
//           },
//         ),
//       ],
//     );
//   }
// }
//
