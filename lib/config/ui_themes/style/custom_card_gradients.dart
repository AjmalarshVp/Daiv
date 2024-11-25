
import 'package:daiv/common_import.dart';

class CustomCardTheme extends ThemeExtension<CustomCardTheme> {
  final LinearGradient value;
  final LinearGradient merchandiseTopGradient;
  final LinearGradient subCategoryGradient;
  final LinearGradient tabBarLinearGradient;
  final LinearGradient searchBoxGradient;
  final LinearGradient musicBoxGradient;
  final Color productCardColor;

  CustomCardTheme({
    required this.value,
    required this.merchandiseTopGradient,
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
        value: value ?? this.value,
        tabBarLinearGradient: tabBarLinearGradient ?? this.tabBarLinearGradient,
        merchandiseTopGradient:
            merchandiseTopGradient ?? this.merchandiseTopGradient,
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
        value: value,
        tabBarLinearGradient: tabBarLinearGradient,
        merchandiseTopGradient: merchandiseTopGradient,
        subCategoryGradient: subCategoryGradient,
        searchBoxGradient: searchBoxGradient,
        musicBoxGradient: musicBoxGradient,
        productCardColor: productCardColor);
  }
}
