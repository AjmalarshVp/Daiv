import 'package:daiv/common_import.dart';

class CustomColors extends ThemeExtension<CustomColors> {
  final ColorPalette greenColors;
  final ColorPalette redColors;
  final ColorPalette blackColor;
  final ColorPalette grayColors;
  final ColorPalette orangeColors;

  CustomColors({
    required this.greenColors,
    required this.redColors,
    required this.blackColor,
    required this.grayColors,
    required this.orangeColors,
  });

  @override
  ThemeExtension<CustomColors> copyWith({
    ColorPalette? greenColors,
    ColorPalette? redColors,
    ColorPalette? orangeColors,
  }) {
    return CustomColors(
      greenColors: greenColors ?? this.greenColors,
      redColors: redColors ?? this.redColors,
      orangeColors: orangeColors ?? this.orangeColors,
      grayColors: grayColors,
      blackColor: blackColor,
    );
  }

  @override
  ThemeExtension<CustomColors> lerp(
      ThemeExtension<CustomColors>? other, double t) {
    if (other is! CustomColors) {
      return this;
    }

    return CustomColors(
      greenColors: ColorPalette(
        fourthColor: Color.lerp(
            greenColors.fourthColor, other.greenColors.fourthColor, t),
        secondColor: Color.lerp(
            greenColors.secondColor, other.greenColors.secondColor, t),
        thirdColor:
            Color.lerp(greenColors.thirdColor, other.greenColors.thirdColor, t),
      ),
      redColors: ColorPalette(),
      orangeColors: ColorPalette(
        primary:
            Color.lerp(orangeColors.primary, other.orangeColors.primary, t),
      ),
      blackColor: ColorPalette(
        primary: Color.lerp(blackColor.primary, other.blackColor.primary, t),
      ),
      grayColors: ColorPalette(
        primary: Color.lerp(grayColors.primary, other.grayColors.primary, t),
      ),
    );
  }
}

class ColorPalette {
  final Color? primary;
  final Color? secondColor;
  final Color? thirdColor;
  final Color? fourthColor;

  ColorPalette({
    this.fourthColor,
    this.primary,
    this.secondColor,
    this.thirdColor,
  });
}
