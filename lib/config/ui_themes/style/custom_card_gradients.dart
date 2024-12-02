import 'package:daiv/common_import.dart';

class CustomCardTheme extends ThemeExtension<CustomCardTheme> {
  final LinearGradient outLineBorderGradient;
  final LinearGradient outLineDisableBorderGradient;
  final LinearGradient subCategoryGradient;
  final LinearGradient tabBarLinearGradient;
  final LinearGradient searchBoxGradient;
  final LinearGradient musicBoxGradient;
  final Color productCardColor;

  CustomCardTheme({
    required this.outLineBorderGradient,
    required this.outLineDisableBorderGradient,
    required this.subCategoryGradient,
    required this.searchBoxGradient,
    required this.tabBarLinearGradient,
    required this.musicBoxGradient,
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
        outLineBorderGradient: value ?? this.outLineBorderGradient,
        tabBarLinearGradient: tabBarLinearGradient ?? this.tabBarLinearGradient,
        outLineDisableBorderGradient:
            merchandiseTopGradient ?? this.outLineDisableBorderGradient,
        subCategoryGradient: subCategoryGradient ?? this.subCategoryGradient,
        musicBoxGradient: musicBoxGradient ?? this.musicBoxGradient,
        searchBoxGradient: searchBoxGradient ?? this.searchBoxGradient,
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
        subCategoryGradient: subCategoryGradient,
        searchBoxGradient: searchBoxGradient,
        musicBoxGradient: musicBoxGradient,
        productCardColor: productCardColor);
  }
}
