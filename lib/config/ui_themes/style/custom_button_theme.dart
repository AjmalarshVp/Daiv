
import 'package:daiv/common_import.dart';

class CustomButtonStyle {
  final TextStyle? textStyle;
  final double? elevation;
  final Color? onPrimary;
  final Color? shadowColor;
  final BorderSide? border;
  final LinearGradient? backgroundColor;
  final Color? disabledBackgroundColor;

  CustomButtonStyle({
    this.textStyle,
    this.elevation,
    this.onPrimary,
    this.shadowColor,
    this.backgroundColor,
    this.border,
    this.disabledBackgroundColor,
  });
}

class ButtonWithBorder extends ThemeExtension<ButtonWithBorder> {
  final CustomButtonStyle buttonStyle;

  ButtonWithBorder({
    required this.buttonStyle,
  });

  @override
  ThemeExtension<ButtonWithBorder> copyWith({CustomButtonStyle? buttonStyle}) {
    return ButtonWithBorder(
      buttonStyle: buttonStyle ?? this.buttonStyle,
    );
  }

  @override
  ThemeExtension<ButtonWithBorder> lerp(
      ThemeExtension<ButtonWithBorder>? other, double t) {
    if (other is! ButtonWithBorder) {
      return this;
    }

    return ButtonWithBorder(
      buttonStyle: CustomButtonStyle(
        textStyle: TextStyle.lerp(
            buttonStyle.textStyle, other.buttonStyle.textStyle, t),
        onPrimary:
            Color.lerp(buttonStyle.onPrimary, other.buttonStyle.onPrimary, t),
        shadowColor: Color.lerp(
            buttonStyle.shadowColor, other.buttonStyle.shadowColor, t),
        backgroundColor: LinearGradient.lerp(
            buttonStyle.backgroundColor, other.buttonStyle.backgroundColor, t),
        border: buttonStyle.border != null
            ? BorderSide.lerp(buttonStyle.border!, other.buttonStyle.border!, t)
            : null,
      ),
    );
  }
}
