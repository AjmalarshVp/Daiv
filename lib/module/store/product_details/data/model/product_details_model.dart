class ProductDetailsModel {
  final int productId;
  final String productName;
  final String description;
  final num price;
  final num discount;
  final bool favourite;
  final int feedbacksCount;
  final String rating;
  final bool inStock;
  final List<String> images;
  final List<Variant> variants;

  ProductDetailsModel({
    required this.productId,
    required this.productName,
    required this.description,
    required this.price,
    required this.discount,
    required this.favourite,
    required this.feedbacksCount,
    required this.rating,
    required this.inStock,
    required this.images,
    required this.variants,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) =>
      ProductDetailsModel(
        productId: json["productId"],
        productName: json["productName"],
        description: json["description"],
        price: json["price"],
        discount: json["discount"],
        favourite: json["favourite"],
        feedbacksCount: json["feedbacksCount"],
        rating: json["rating"]?.toInt().toString() ?? '0',
        inStock: json["inStock"],
        images: json["images"] != null
            ? List<String>.from(json["images"].map((x) => x))
            : [],
        variants: List<Variant>.from(
            json["variants"].map((x) => Variant.fromJson(x))),
      );
}

class Variant {
  final int variantId;
  final String colorCode;
  final String colorName;
  final String sizeCode;
  final num size;
  final String sizeUnit;
  final List<String> images;
  final num additionalPrice;
  final num discount;
  final bool inStock;

  Variant({
    required this.variantId,
    required this.colorCode,
    required this.colorName,
    required this.sizeCode,
    required this.size,
    required this.sizeUnit,
    required this.images,
    required this.additionalPrice,
    required this.discount,
    required this.inStock,
  });

  factory Variant.fromJson(Map<String, dynamic> json) => Variant(
        variantId: json["variantId"],
        colorCode: json["colorCode"] ?? '',
        colorName: json["colorName"] ?? '',
        sizeCode: json["sizeCode"] ?? '',
        size: json["size"] ?? '',
        sizeUnit: json["sizeUnit"] ?? '',
        images: List<String>.from(json["images"].map((x) => x)),
        additionalPrice: json["additionalPrice"],
        discount: json["discount"],
        inStock: json["inStock"],
      );
}
