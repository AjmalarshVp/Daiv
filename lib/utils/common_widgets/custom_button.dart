import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';

import '../../common_import.dart';
import '../../config/ui_themes/style/custom_button_theme.dart';
import 'custom_text_widget.dart';

class CommonElevatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;

  final BorderRadius borderRadius;
  final TextStyle? labelTStyle;

  final bool isBorderEnable;
  final double? width;
  final double? height;
  final bool isListTile;
  final bool isDisable;
  final Widget? suffixWidget;
  final Gradient? gradient;
  final bool? isLoading;
  final Color? color;
  final Color? bgColor;
  final Widget? buttonWidget;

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
      this.isListTile = false,
      this.isDisable = false,
      this.gradient,
      this.isLoading = false,
      this.color,
      this.bgColor,
      this.buttonWidget})
      : assert(
          label.isNotEmpty,
          'label should not be empty',
        );

  static const _defaultBorderRadius = BorderRadius.all(
    Radius.circular(10),
  );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isDisable ? null : onPressed,
      child: Container(
        height: height ?? MediaQuery.of(context).size.height * 0.07,
        width: width ?? MediaQuery.of(context).size.width - 50,
        decoration: BoxDecoration(
          color: isDisable
              ? bgColor ??
                  Theme.of(context)
                      .extension<ButtonWithBorder>()!
                      .buttonStyle
                      .disabledBackgroundColor
              : isBorderEnable
                  ? const Color(0xff141317)
                  : bgColor,
          border: isBorderEnable
              ? Border.all(
                  color:
                      color != null ? color! : Theme.of(context).disabledColor,
                  width: 1)
              : null,
          borderRadius: _defaultBorderRadius,
          gradient: bgColor != null
              ? null
              : isBorderEnable
                  ? const LinearGradient(
                      colors: [Color(0xff141317), Color(0xff141317)])
                  : isDisable
                      ? null
                      : gradient ??
                          Theme.of(context)
                              .extension<ButtonWithBorder>()!
                              .buttonStyle
                              .backgroundColor,
        ),
        child: isLoading!
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : buttonWidget ??
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (labelTStyle == null) ...[
                      TextWidget(
                        tStyle: isListTile
                            ? Theme.of(context)
                                .extension<TextStyleThemeExtension>()!
                                .medium15!
                            : Theme.of(context)
                                .extension<TextStyleThemeExtension>()!
                                .bold16!
                                .copyWith(
                                    color: isDisable
                                        ? const Color(0xff1D1D27)
                                        : isBorderEnable
                                            ? Colors.white
                                            : Theme.of(context)
                                                .extension<ButtonWithBorder>()!
                                                .buttonStyle
                                                .textStyle!
                                                .color),
                        textContent: label,
                      )
                    ] else ...[
                      TextWidget(
                        tStyle: labelTStyle ??
                            Theme.of(context)
                                .extension<TextStyleThemeExtension>()!
                                .bold14!,
                        textContent: label,
                      )
                    ],
                    if (suffixWidget != null) ...[
                      const SizedBox(
                        width: 10,
                      ),
                      suffixWidget!
                    ]
                  ],
                ),
      ),
    );
  }
}
