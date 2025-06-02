import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_button_theme.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/config/ui_themes/theme.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:touch_ripple_effect/touch_ripple_effect.dart';

class CommonElevatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;

  final BorderRadius borderRadius;
  final TextStyle? labelTStyle;

  final bool isBorderEnable;
  final double? width;
  final double? height;
  final bool isDisable;
  final Widget? suffixWidget;
  final Gradient? gradient;
  final bool? isLoading;
  final Color? color;
  final Color? textColor;
  final Color? bgColor;
  final Widget? buttonWidget;
  final bool? shadow;

  CommonElevatedButton(
      {super.key,
      required this.label,
      this.onPressed,
      this.borderRadius = _defaultBorderRadius,
      this.isBorderEnable = false,
      this.width,
      this.labelTStyle,
      this.height,
      this.suffixWidget,
      this.isDisable = false,
      this.gradient,
      this.isLoading = false,
      this.color,
      this.textColor,
      this.bgColor,
      this.buttonWidget,
      this.shadow = false})
      : assert(
          label.isNotEmpty,
          'label should not be empty',
        );

  static const _defaultBorderRadius = BorderRadius.all(
    Radius.circular(10),
  );

  @override
  Widget build(BuildContext context) {
    return TouchRippleEffect(
      rippleColor:
          isDisable ? Colors.grey : bgColor ?? Theme.of(context).primaryColor,
      height: height ?? MediaQuery.of(context).size.height * 0.07,
      width: width,
      shadow: shadow!
          ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                spreadRadius: 4,
                blurRadius: 10,
                offset: const Offset(0, 3),
              )
            ]
          : [],
      borderRadius: _defaultBorderRadius,
      child: Padding(
        padding: const EdgeInsets.all(0),
        child: GestureDetector(
          onTap: isDisable ? null : onPressed,
          child: Container(
            height: height ?? MediaQuery.of(context).size.height * 0.07,
            width: width,
            // padding: EdgeInsets.symmetric(horizontal: 10.w),
            decoration: BoxDecoration(
              image: isDisable || gradient != null || bgColor != null
                  ? null
                  : const DecorationImage(
                      image: AssetImage(
                        AssetsPath.commonButtonBg,
                      ),
                      fit: BoxFit.fill),
              boxShadow: shadow!
                  ? [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        spreadRadius: 4,
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      )
                    ]
                  : [],
              color: isDisable
                  ? bgColor ?? themeData.disabledColor
                  : isBorderEnable
                      ? const Color(0xff141317)
                      : bgColor,
              border: isBorderEnable
                  ? Border.all(
                      color: color != null
                          ? color!
                          : Theme.of(context).disabledColor,
                      width: 1)
                  : null,
              borderRadius: _defaultBorderRadius,
              gradient: bgColor != null
                  ? null
                  : isBorderEnable
                      ? const LinearGradient(
                          // colors: [Color(0xff141317), Color(0xff141317)])
                          colors: [
                              Color(0xffee953b),
                              Color(0xffee953b),
                            ])
                      : isDisable
                          ? null
                          : gradient ??
                              themeData
                                  .extension<ButtonWithBorder>()!
                                  .buttonStyle
                                  .backgroundColor,
            ),
            child: isLoading!
                ? const Center(
                    child: CircularProgressIndicator(
                      color: Colors.white,
                    ),
                  )
                : buttonWidget ??
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          label.isNotEmpty ? label : "",
                          style: labelTStyle ??
                              Theme.of(context)
                                  .extension<TextStyleThemeExtension>()!
                                  .bold16!
                                  .copyWith(color: textColor ?? Colors.white),
                        ),
                        if (suffixWidget != null) ...[
                          const SizedBox(
                            width: 10,
                          ),
                          suffixWidget!
                        ]
                      ],
                    ),
          ),
        ),
      ),
    );
  }
}

class CommonElevatedButtonWithoutEffect extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;

  final BorderRadius borderRadius;
  final TextStyle? labelTStyle;

  final bool isBorderEnable;
  final double? width;
  final double? height;
  final bool isDisable;
  final Widget? suffixWidget;
  final Gradient? gradient;
  final bool? isLoading;
  final Color? color;
  final Color? textColor;
  final Color? bgColor;
  final Widget? buttonWidget;
  final bool? shadow;

  CommonElevatedButtonWithoutEffect(
      {super.key,
      required this.label,
      this.onPressed,
      this.borderRadius = _defaultBorderRadius,
      this.isBorderEnable = false,
      this.width,
      this.labelTStyle,
      this.height,
      this.suffixWidget,
      this.isDisable = false,
      this.gradient,
      this.isLoading = false,
      this.color,
      this.textColor,
      this.bgColor,
      this.buttonWidget,
      this.shadow = false})
      : assert(
          label.isNotEmpty,
          'label should not be empty',
        );

  static const _defaultBorderRadius = BorderRadius.all(
    Radius.circular(10),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0),
      child: GestureDetector(
        onTap: isDisable ? null : onPressed,
        child: Container(
          height: height ?? MediaQuery.of(context).size.height * 0.07,
          width: width,
          // padding: EdgeInsets.symmetric(horizontal: 10.w),
          decoration: BoxDecoration(
            image: isDisable || gradient != null || bgColor != null
                ? null
                : const DecorationImage(
                    image: AssetImage(
                      AssetsPath.commonButtonBg,
                    ),
                    fit: BoxFit.fill),
            boxShadow: shadow!
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      spreadRadius: 4,
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    )
                  ]
                : [],
            color: isDisable
                ? bgColor ?? themeData.disabledColor
                : isBorderEnable
                    ? const Color(0xff141317)
                    : bgColor,
            border: isBorderEnable
                ? Border.all(
                    color: color != null
                        ? color!
                        : Theme.of(context).disabledColor,
                    width: 1)
                : null,
            borderRadius: _defaultBorderRadius,
            gradient: bgColor != null
                ? null
                : isBorderEnable
                    ? const LinearGradient(
                        // colors: [Color(0xff141317), Color(0xff141317)])
                        colors: [
                            Color(0xffee953b),
                            Color(0xffee953b),
                          ])
                    : isDisable
                        ? null
                        : gradient ??
                            themeData
                                .extension<ButtonWithBorder>()!
                                .buttonStyle
                                .backgroundColor,
          ),
          child: isLoading!
              ? const Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                  ),
                )
              : buttonWidget ??
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        label.isNotEmpty ? label : "",
                        style: labelTStyle ??
                            Theme.of(context)
                                .extension<TextStyleThemeExtension>()!
                                .bold16!
                                .copyWith(color: textColor ?? Colors.white),
                      ),
                      if (suffixWidget != null) ...[
                        const SizedBox(
                          width: 10,
                        ),
                        suffixWidget!
                      ]
                    ],
                  ),
        ),
      ),
    );
  }
}
