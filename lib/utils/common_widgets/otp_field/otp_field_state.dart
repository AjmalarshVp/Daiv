import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'cursor_painter.dart';
import 'gradient_box_border.dart';
import 'otp_field.dart';

class OtpFieldState extends State<OtpField> with TickerProviderStateMixin {
  late FocusNode _focusNode;
  late List<String> otpInput;
  late AnimationController _cursorController;
  late Animation<double> _cursorAnimation;
  final TextEditingController controller = TextEditingController();
  bool ending = false;
  bool hasFocus = false;
  String text = '';
  bool isError = false;
  String errorMessage = "";

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode;
    otpInput = [];

    for (var i = 0; i < widget.maxLength; i++) {
      if (widget.preFilledValue != null) {
        otpInput.add(widget.preFilledValue![i]);
      } else {
        otpInput.add('');
      }
    }

    _focusNode.addListener(_focusListener);
    _cursorController = AnimationController(
        duration: const Duration(milliseconds: 1000), vsync: this);
    _cursorAnimation = Tween<double>(
      begin: 1,
      end: 0,
    ).animate(CurvedAnimation(
      parent: _cursorController,
      curve: Curves.easeIn,
    ));
    _cursorController.repeat();
  }

  @override
  void dispose() {
    _focusNode.removeListener(_focusListener);
    _focusNode.dispose();
    controller.dispose();
    _cursorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _viewWithOutCustomKeyBoard(),
        if (isError)
          Padding(
            padding: const EdgeInsets.only(top: 16,left: 8,bottom: 19,),
            child: Text(
              errorMessage,
              style: const TextStyle(color: Colors.red, fontSize: 14),
            ),
          ),
      ],
    );
  }

  Widget _viewWithOutCustomKeyBoard() {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _focusNode.requestFocus(),
      child: SizedBox(
        height: widget.fieldHeight,
        child: Stack(children: [
          Row(
            mainAxisAlignment:
            widget.mainAxisAlignment ?? MainAxisAlignment.center,
            children: _buildBody(context),
          ),
          AbsorbPointer(
            absorbing: true,
            child: Opacity(
              opacity: 0.0,
              child: TextField(
                controller: controller,
                maxLength: widget.maxLength,
                readOnly: widget.readOnly ?? false,
                textCapitalization: TextCapitalization.characters,
                autofocus: false,
                enableInteractiveSelection: false,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                ],
                focusNode: _focusNode,
                textInputAction: widget.textInputAction,
                keyboardType: TextInputType.number,
                onSubmitted: (text) {
                  debugPrint(text);
                },
                onChanged: (text) {
                  this.text = text;

                  if (ending && text.length == widget.maxLength) {
                    return;
                  }

                  setState(() {
                    errorMessage = ""; // Clear error message when typing
                  });

                  _bindTextIntoWidget(text);
                  widget.onChange(text);
                  debugPrint("OTP Input: $otpInput");
                  ending = text.length == widget.maxLength;

                  if (ending) {
                    _validateOtp(text); // Validate OTP after entering complete OTP
                    widget.onSubmit(text);
                    FocusScope.of(context).unfocus();
                  }
                },
              ),
            ),
          )
        ]),
      ),
    );
  }

  void _validateOtp(String enteredOtp) {
    String otpInputString = otpInput.join('');

    print('Entered OTP: $enteredOtp');
    print('OTP Input as String: $otpInputString');

    if (enteredOtp.trim() != otpInputString.trim()) {
      setState(() {
        isError = true;
        errorMessage = "OTP is invalid, please try again";
      });
    } else {
      setState(() {
        isError = false;
        errorMessage = ""; // Clear error message
      });
    }
  }


  List<Widget> _buildBody(BuildContext context) {
    var tmp = <Widget>[];
    for (var i = 0; i < widget.maxLength; i++) {
      tmp.add(_buildFieldInput(context, i));
      if (i < widget.maxLength - 1) {
        tmp.add(SizedBox(
          width: widget.otpFieldStyle!.fieldPadding,
        ));
      }
    }
    return tmp;
  }

  Widget cursorWidget({Color? cursorColor, double? cursorWidth, int? index}) {
    return Container(
      padding: otpInput[index ?? 0].isNotEmpty
          ? const EdgeInsets.only(left: 15)
          : EdgeInsets.zero,
      child: FadeTransition(
        opacity: _cursorAnimation,
        child: CustomPaint(
          size: const Size(0, 25),
          painter: CursorPainter(
            cursorColor: cursorColor,
            cursorWidth: cursorWidth,
          ),
        ),
      ),
    );
  }

  Widget _buildFieldInput(BuildContext context, int i) {
    Color fieldBorderColor;
    Color? fieldBackgroundColor;
    Gradient? fieldBorderGradient;
    BoxDecoration boxDecoration;
    BoxDecoration? foregroundBoxDecoration;

    Widget showCursorWidget() => widget.showCursor!
        ? _shouldHighlight(i)
        ? cursorWidget(
        cursorColor: widget.cursorColor,
        cursorWidth: widget.cursorWidth,
        index: i)
        : const SizedBox.shrink()
        : const SizedBox.shrink();

    // Check if OTP is invalid
    if (isError) {
      fieldBorderColor = Colors.redAccent;  // Set border color to red if OTP is invalid
    } else {
      fieldBorderColor = widget.highlightBorder && _shouldHighlight(i)
          ? widget.otpFieldStyle!.activeFieldBorderColor
          : (otpInput[i].isNotEmpty &&
          widget.otpFieldStyle?.filledFieldBorderColor != Colors.transparent)
          ? widget.otpFieldStyle!.filledFieldBorderColor
          : widget.otpFieldStyle!.defaultFieldBorderColor;
    }

    fieldBackgroundColor = widget.highlightBorder && _shouldHighlight(i)
        ? widget.otpFieldStyle!.activeFieldBackgroundColor
        : (otpInput[i].isNotEmpty &&
        widget.otpFieldStyle?.filledFieldBackgroundColor != Colors.transparent)
        ? widget.otpFieldStyle!.filledFieldBackgroundColor
        : widget.otpFieldStyle!.defaultFieldBackgroundColor;

    fieldBorderGradient = widget.highlightBorder &&
        _shouldHighlight(i) &&
        widget.otpFieldStyle?.activeFieldBorderGradient != null
        ? widget.otpFieldStyle!.activeFieldBorderGradient
        : (otpInput[i].isNotEmpty &&
        widget.otpFieldStyle?.filledFieldBorderGradient != null)
        ? widget.otpFieldStyle!.filledFieldBorderGradient
        : widget.otpFieldStyle?.defaultFieldBorderGradient;

    // Define the decoration for the field based on the field style
    if (widget.otpFieldDecoration == OtpFieldDecoration.underlinedPinBoxDecoration) {
      boxDecoration = BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: fieldBorderColor,
            width: 2.0,
          ),
        ),
      );
    } else if (widget.otpFieldDecoration == OtpFieldDecoration.defaultPinBoxDecoration) {
      boxDecoration = BoxDecoration(
          border: Border.all(color: fieldBorderColor, width: 2.0),
          color: fieldBackgroundColor,
          borderRadius: BorderRadius.circular(8.0));

      if (fieldBorderGradient != null) {
        foregroundBoxDecoration = BoxDecoration(
            border: GradientBoxBorder(
              gradient: fieldBorderGradient,
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(8.0));
      }
    } else if (widget.otpFieldDecoration == OtpFieldDecoration.roundedPinBoxDecoration) {
      boxDecoration = BoxDecoration(
        border: Border.all(
          color: fieldBorderColor,
          width: widget.otpFieldStyle!.fieldBorderWidth,
        ),
        shape: BoxShape.circle,
        color: fieldBackgroundColor,
      );
      if (fieldBorderGradient != null) {
        foregroundBoxDecoration = BoxDecoration(
          border: GradientBoxBorder(
            gradient: fieldBorderGradient,
            width: 2.0,
          ),
          shape: BoxShape.circle,
        );
      }
    } else {
      boxDecoration = BoxDecoration(
          border: Border.all(color: fieldBorderColor, width: 2.0),
          color: fieldBackgroundColor,
          borderRadius: BorderRadius.circular(widget.otpFieldStyle!.fieldBorderRadius));
      if (fieldBorderGradient != null) {
        foregroundBoxDecoration = BoxDecoration(
            border: GradientBoxBorder(
              gradient: fieldBorderGradient,
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(widget.otpFieldStyle!.fieldBorderRadius));
      }
    }

    return Container(
        width: widget.fieldWidth,
        alignment: Alignment.center,
        foregroundDecoration: foregroundBoxDecoration,
        decoration: boxDecoration,
        child: Stack(
          children: [
            Center(
              child: showCursorWidget(),
            ),
            Center(
              child: Text(
                _getPinDisplay(i),
                style: TextStyle(
                  color: isError ? Colors.redAccent : widget.otpFieldStyle?.textStyle?.color,  // Change text color to red if OTP is invalid
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ));
  }


  String _getPinDisplay(int position) {
    var display = '';
    var value = otpInput[position];
    switch (widget.otpFieldInputType) {
      case OtpFieldInputType.password:
        display = '*';
        break;
      case OtpFieldInputType.custom:
        display = widget.otpInputCustom;
        break;
      default:
        display = value;
        break;
    }
    return value.isNotEmpty ? display : value;
  }

  void _bindTextIntoWidget(String text) {
    ///Reset value
    for (var i = text.length; i < otpInput.length; i++) {
      otpInput[i] = '';
    }
    if (text.isNotEmpty) {
      for (var i = 0; i < text.length; i++) {
        otpInput[i] = text[i];
      }
    }
  }

  void _focusListener() {
    if (mounted == true) {
      setState(() {
        hasFocus = _focusNode.hasFocus;
      });
    }
  }

  bool _shouldHighlight(int i) {
    return hasFocus &&
        (i == text.length ||
            (i == text.length - 1 && text.length == widget.maxLength));
  }

  clearOtp() {
    controller.text = '';
    setState(() {
      _focusNode = FocusNode();
      otpInput = [];
      for (var i = 0; i < widget.maxLength; i++) {
        otpInput.add('');
      }
      _focusNode.addListener(_focusListener);
      ending = false;
      hasFocus = widget.highlightBorder;
      text = '';
    });
  }
}

enum OtpFieldInputType { none, password, custom }

enum OtpFieldDecoration {
  defaultPinBoxDecoration,
  underlinedPinBoxDecoration,
  roundedPinBoxDecoration,
  custom
}
