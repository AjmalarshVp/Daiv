// class ProductDetailsModel {
//   final int productId;
//   final String productName;
//   final String description;
//   // final String featuresBenefits;
//   // final List<String> imagesUrl;
//   // final String thumbnailUrl;
//   // final String videoUrl;
//   final String keywordsTags;
//   final String unit;
//   // final int packUnitVolume;
//   // final String packUnit;
//   final num mrp;
//   final num sellingPrice;
//   final num gst;
//   final String gstUnit;
//   final num shippingCost;
//   final bool inStock;
//   final bool isFavourite;
//   final num rating;
//
//   ProductDetailsModel({
//     required this.productId,
//     required this.productName,
//     required this.description,
//     // required this.featuresBenefits,
//     // required this.imagesUrl,
//     // required this.thumbnailUrl,
//     // required this.videoUrl,
//     required this.keywordsTags,
//     required this.unit,
//     // required this.packUnitVolume,
//     // required this.packUnit,
//     required this.mrp,
//     required this.sellingPrice,
//     required this.gst,
//     required this.gstUnit,
//     required this.shippingCost,
//     required this.inStock,
//     required this.isFavourite,
//     required this.rating,
//   });
//
//   factory ProductDetailsModel.fromJson(Map<String, dynamic> json) =>
//       ProductDetailsModel(
//         productId: json["id"],
//         productName: json["name"],
//         description: json["description"],
//         // featuresBenefits: json["featuresBenefits"],
//         // imagesUrl: List<String>.from(json["imagesUrl"].map((x) => x)),
//         // thumbnailUrl: json["thumbnailUrl"],
//         // videoUrl: json["videoUrl"],
//         keywordsTags: json["keywordsTags"],
//         unit: json["unit"],
//         // packUnitVolume: json["packUnitVolume"],
//         // packUnit: json["packUnit"],
//         mrp: json["mrp"],
//         sellingPrice: json["sellingPrice"],
//         gst: json["gst"],
//         gstUnit: json["gstUnit"],
//         shippingCost: json["shippingCost"],
//         inStock: true,
//         isFavourite: json["isFavourite"],
//         rating: 3.6,
//       );
// }

// To parse this JSON data, do
//
//     final productDetailsModel = productDetailsModelFromJson(jsonString);

import 'dart:convert';

ProductDetailsModel productDetailsModelFromJson(String str) =>
    ProductDetailsModel.fromJson(json.decode(str));

String productDetailsModelToJson(ProductDetailsModel data) =>
    json.encode(data.toJson());

class ProductDetailsModel {
  final int? id;
  final String? productType;
  final String? name;
  final List<String>? imageUrls;
  final dynamic videoUrl;
  final String? shortDescription;
  final dynamic averageRating;
  final num? sellingPrice;
  final double? mrp;
  final double? discountPercentage;
  final int? quantity;
  final int? packUnitVolume;
  final String? unit;
  final String? description;
  final String? additionalInfo;
  final int? totalStock;
  final List<SimilarProduct>? similarProducts;
  final bool? favourite;
  final bool? addedToCart;

  ProductDetailsModel(
      {this.id,
      this.productType,
      this.name,
      this.imageUrls,
      this.videoUrl,
      this.shortDescription,
      this.averageRating,
      this.sellingPrice,
      this.mrp,
      this.discountPercentage,
      this.quantity,
      this.packUnitVolume,
      this.unit,
      this.description,
      this.additionalInfo,
      this.totalStock,
      this.similarProducts,
      this.favourite,
      this.addedToCart});

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) =>
      ProductDetailsModel(
        id: json["id"],
        productType: json["productType"],
        name: json["name"],
        imageUrls: json["imageUrls"] == null
            ? []
            : List<String>.from(json["imageUrls"]!.map((x) => x)),
        videoUrl: json["videoUrl"],
        shortDescription: json["shortDescription"],
        averageRating: json["averageRating"],
        sellingPrice: json["sellingPrice"],
        mrp: json["mrp"],
        discountPercentage: json["discountPercentage"],
        quantity: json["quantity"],
        packUnitVolume: json["packUnitVolume"],
        unit: json["unit"],
        description: json["description"],
        additionalInfo: json["additionalInfo"],
        totalStock: json["totalStock"],
        similarProducts: json["similarProducts"] == null
            ? []
            : List<SimilarProduct>.from(json["similarProducts"]!
                .map((x) => SimilarProduct.fromJson(x))),
        favourite: json["favourite"],
        addedToCart: json["addedToCart"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "productType": productType,
        "name": name,
        "imageUrls": imageUrls == null
            ? []
            : List<dynamic>.from(imageUrls!.map((x) => x)),
        "videoUrl": videoUrl,
        "shortDescription": shortDescription,
        "averageRating": averageRating,
        "sellingPrice": sellingPrice,
        "mrp": mrp,
        "discountPercentage": discountPercentage,
        "quantity": quantity,
        "packUnitVolume": packUnitVolume,
        "unit": unit,
        "description": description,
        "additionalInfo": additionalInfo,
        "totalStock": totalStock,
        "similarProducts": similarProducts == null
            ? []
            : List<dynamic>.from(similarProducts!.map((x) => x.toJson())),
        "favourite": favourite,
        "addedToCart": addedToCart,
      };
}

class SimilarProduct {
  final int? id;
  final String? productType;
  final String? thumbnailUrl;
  final String? productName;
  final double? averageRatings;
  final int? noOfRatings;
  final num? sellingPrice;
  final num? mrp;
  final num? discountPercentage;
  final bool? favourite;

  SimilarProduct({
    this.id,
    this.productType,
    this.thumbnailUrl,
    this.productName,
    this.averageRatings,
    this.noOfRatings,
    this.sellingPrice,
    this.mrp,
    this.discountPercentage,
    this.favourite,
  });

  factory SimilarProduct.fromJson(Map<String, dynamic> json) => SimilarProduct(
        id: json["id"],
        productType: json["productType"],
        thumbnailUrl: json["thumbnailUrl"],
        productName: json["productName"],
        averageRatings: json["averageRatings"],
        noOfRatings: json["noOfRatings"],
        sellingPrice: json["sellingPrice"],
        mrp: json["mrp"],
        discountPercentage: json["discountPercentage"]?.toDouble(),
        favourite: json["favourite"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "productType": productType,
        "thumbnailUrl": thumbnailUrl,
        "productName": productName,
        "averageRatings": averageRatings,
        "noOfRatings": noOfRatings,
        "sellingPrice": sellingPrice,
        "mrp": mrp,
        "discountPercentage": discountPercentage,
        "favourite": favourite,
      };
}
