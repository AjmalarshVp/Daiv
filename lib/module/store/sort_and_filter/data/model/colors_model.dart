class ColorsModel {
  final List<ProductsColor> colors;

  ColorsModel({
    required this.colors,
  });

  factory ColorsModel.fromJson(Map<String, dynamic> json) => ColorsModel(
        colors: List<ProductsColor>.from(
            json["colors"].map((x) => ProductsColor.fromJson(x))),
      );
}

class ProductsColor {
  final String colorCode;
  final String colorName;
  final int count;

  ProductsColor({
    required this.colorCode,
    required this.colorName,
    required this.count,
  });

  factory ProductsColor.fromJson(Map<String, dynamic> json) => ProductsColor(
        colorCode: json["colorCode"],
        colorName: json["colorName"],
        count: json["count"],
      );
}
