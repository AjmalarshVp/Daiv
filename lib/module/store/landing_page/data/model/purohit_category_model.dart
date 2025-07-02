// To parse this JSON data, do
//
//     final purohitCategory = purohitCategoryFromJson(jsonString);

import 'dart:convert';

PurohitCategory purohitCategoryFromJson(String str) =>
    PurohitCategory.fromJson(json.decode(str));

String purohitCategoryToJson(PurohitCategory data) =>
    json.encode(data.toJson());

class PurohitCategory {
  final List<PurohitCategoryData>? responses;

  PurohitCategory({
    this.responses,
  });

  factory PurohitCategory.fromJson(Map<String, dynamic> json) =>
      PurohitCategory(
        responses: json["responses"] == null
            ? []
            : List<PurohitCategoryData>.from(
                json["responses"]!.map((x) => PurohitCategoryData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "responses": responses == null
            ? []
            : List<dynamic>.from(responses!.map((x) => x.toJson())),
      };
}

class PurohitCategoryData {
  final int? subCategoryId;
  final String? subCategoryName;
  final String? imageUrl;
  final double? startingPrice;

  PurohitCategoryData({
    this.subCategoryId,
    this.subCategoryName,
    this.imageUrl,
    this.startingPrice,
  });

  factory PurohitCategoryData.fromJson(Map<String, dynamic> json) =>
      PurohitCategoryData(
        subCategoryId: json["subCategoryId"],
        subCategoryName: json["subCategoryName"],
        imageUrl: json["imageUrl"],
        startingPrice: json["startingPrice"],
      );

  Map<String, dynamic> toJson() => {
        "subCategoryId": subCategoryId,
        "subCategoryName": subCategoryName,
        "imageUrl": imageUrl,
        "startingPrice": startingPrice,
      };
}
