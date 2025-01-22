import 'package:daiv/common_import.dart';

class CustomCardTheme extends ThemeExtension<CustomCardTheme> {
  final LinearGradient outLineBorderGradient;
  final LinearGradient outLineDisableBorderGradient;
  final LinearGradient gameCardGradient;
  final LinearGradient tabBarLinearGradient;
  final LinearGradient successBoxGradient;
  final LinearGradient cancelBoxGradient;
  final Color productCardColor;

  CustomCardTheme({
    required this.outLineBorderGradient,
    required this.outLineDisableBorderGradient,
    required this.gameCardGradient,
    required this.successBoxGradient,
    required this.tabBarLinearGradient,
    required this.cancelBoxGradient,
    required this.productCardColor,
  });

  @override
  ThemeExtension<CustomCardTheme> copyWith(
      {LinearGradient? value,
      LinearGradient? merchandiseTopGradient,
      LinearGradient? subCategoryGradient,
      LinearGradient? musicBoxGradient,
      LinearGradient? searchBoxGradient,
      LinearGradient? tabBarLinearGradient,
      Color? productCardColor}) {
    return CustomCardTheme(
        outLineBorderGradient: value ?? outLineBorderGradient,
        tabBarLinearGradient: tabBarLinearGradient ?? this.tabBarLinearGradient,
        outLineDisableBorderGradient:
            merchandiseTopGradient ?? outLineDisableBorderGradient,
        gameCardGradient: subCategoryGradient ?? gameCardGradient,
        cancelBoxGradient: musicBoxGradient ?? this.cancelBoxGradient,
        successBoxGradient: searchBoxGradient ?? this.successBoxGradient,
        productCardColor: productCardColor ?? this.productCardColor);
  }

  @override
  ThemeExtension<CustomCardTheme> lerp(
      ThemeExtension<CustomCardTheme>? other, double t) {
    if (other is! CustomCardTheme) {
      return this;
    }

    return CustomCardTheme(
        outLineBorderGradient: outLineBorderGradient,
        tabBarLinearGradient: tabBarLinearGradient,
        outLineDisableBorderGradient: outLineDisableBorderGradient,
        gameCardGradient: gameCardGradient,
        successBoxGradient: successBoxGradient,
        cancelBoxGradient: cancelBoxGradient,
        productCardColor: productCardColor);
  }
}
