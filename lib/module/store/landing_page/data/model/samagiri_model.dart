
import 'dart:convert';

SamagriLandingPage samagriLandingPageFromJson(String str) => SamagriLandingPage.fromJson(json.decode(str));

String samagriLandingPageToJson(SamagriLandingPage data) => json.encode(data.toJson());

class SamagriLandingPage {
  final List<ProductCategory>? productCategories;

  SamagriLandingPage({
    this.productCategories,
  });

  factory SamagriLandingPage.fromJson(Map<String, dynamic> json) => SamagriLandingPage(
    productCategories: json["productCategories"] == null ? [] : List<ProductCategory>.from(json["productCategories"]!.map((x) => ProductCategory.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "productCategories": productCategories == null ? [] : List<dynamic>.from(productCategories!.map((x) => x.toJson())),
  };
}

class ProductCategory {
  final int? id;
  final String? productType;
  final String? name;
  final String? iconUrl;
  final double? startingPrice;

  ProductCategory({
    this.id,
    this.productType,
    this.name,
    this.iconUrl,
    this.startingPrice,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) => ProductCategory(
    id: json["id"],
    productType: json["productType"],
    name: json["name"],
    iconUrl: json["iconUrl"],
    startingPrice: json["startingPrice"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "productType": productType,
    "name": name,
    "iconUrl": iconUrl,
    "startingPrice": startingPrice,
  };
}
