class ProductDetailsModel {
  final int productId;
  final String productName;
  final String description;
  // final String featuresBenefits;
  // final List<String> imagesUrl;
  // final String thumbnailUrl;
  // final String videoUrl;
  final String keywordsTags;
  final String unit;
  // final int packUnitVolume;
  // final String packUnit;
  final num mrp;
  final num sellingPrice;
  final num gst;
  final String gstUnit;
  final num shippingCost;
  final bool inStock;
  final bool isFavourite;
  final num rating;

  ProductDetailsModel({
    required this.productId,
    required this.productName,
    required this.description,
    // required this.featuresBenefits,
    // required this.imagesUrl,
    // required this.thumbnailUrl,
    // required this.videoUrl,
    required this.keywordsTags,
    required this.unit,
    // required this.packUnitVolume,
    // required this.packUnit,
    required this.mrp,
    required this.sellingPrice,
    required this.gst,
    required this.gstUnit,
    required this.shippingCost,
    required this.inStock,
    required this.isFavourite,
    required this.rating,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) =>
      ProductDetailsModel(
        productId: json["productId"],
        productName: json["productName"],
        description: json["description"],
        // featuresBenefits: json["featuresBenefits"],
        // imagesUrl: List<String>.from(json["imagesUrl"].map((x) => x)),
        // thumbnailUrl: json["thumbnailUrl"],
        // videoUrl: json["videoUrl"],
        keywordsTags: json["keywordsTags"],
        unit: json["unit"],
        // packUnitVolume: json["packUnitVolume"],
        // packUnit: json["packUnit"],
        mrp: json["mrp"],
        sellingPrice: json["sellingPrice"],
        gst: json["gst"],
        gstUnit: json["gstUnit"],
        shippingCost: json["shippingCost"],
        inStock: true,
        isFavourite: json["isFavourite"],
        rating: 3.6,
      );
}
