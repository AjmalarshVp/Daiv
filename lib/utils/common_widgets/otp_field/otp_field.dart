import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'otp_field_state.dart';
import 'otp_field_style.dart';

typedef OnDone = void Function(String text);
typedef OnChange = void Function(String text);

class OtpField extends StatefulWidget {
  final double fieldHeight;
  final double fieldWidth;
  final int maxLength;
  final OtpFieldStyle? otpFieldStyle;
  final OnDone onSubmit;
  final OnChange onChange;
  final OtpFieldInputType otpFieldInputType;
  final String otpInputCustom;
  final String? preFilledValue;
  final OtpFieldDecoration otpFieldDecoration;
  final TextInputAction textInputAction;
  final bool? autoFillEnable;
  final bool? phoneNumbersHint;
  final String? smsRegex;
  final bool highlightBorder;
  final Color? cursorColor;
  final double? cursorWidth;
  final bool? showCursor;
  final MainAxisAlignment? mainAxisAlignment;
  final Widget? upperChild;
  final Widget? middleChild;
  final bool? readOnly;
  final Function(String)? onCodeChanged;
  final bool Function(String? text)? beforeTextPaste;
  final FocusNode focusNode;

  const OtpField(
      {super.key,
      this.fieldHeight = 50.0,
      this.fieldWidth = 50.0,
      this.maxLength = 4,
      this.onCodeChanged,
      this.otpFieldStyle = const OtpFieldStyle(),
      this.textInputAction = TextInputAction.done,
      this.otpFieldInputType = OtpFieldInputType.none,
      this.otpFieldDecoration = OtpFieldDecoration.underlinedPinBoxDecoration,
      this.otpInputCustom = '',
      this.preFilledValue,
      this.smsRegex,
      this.beforeTextPaste,
      required this.onSubmit,
      required this.onChange,
      this.autoFillEnable = false,
      this.phoneNumbersHint = false,
      this.highlightBorder = true,
      this.showCursor = true,
      this.cursorColor,
      this.cursorWidth = 2,
      this.mainAxisAlignment,
      this.upperChild,
      this.middleChild,
      this.readOnly = false,
      required this.focusNode});

  @override
  State<StatefulWidget> createState() {
    return OtpFieldState();
  }
}

void hideKeyboard() {
  SystemChannels.textInput.invokeMethod('TextInput.hide');
}
