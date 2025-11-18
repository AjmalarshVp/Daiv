class PujariSubCategoryModel {
  String categoryName;
  List<SubCategoryResponse> responses;

  PujariSubCategoryModel({
    required this.categoryName,
    required this.responses,
  });

  factory PujariSubCategoryModel.fromJson(Map<String, dynamic> json) =>
      PujariSubCategoryModel(
        categoryName: json["categoryName"],
        responses: List<SubCategoryResponse>.from(
            json["responses"].map((x) => SubCategoryResponse.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "categoryName": categoryName,
        "responses": List<dynamic>.from(responses.map((x) => x.toJson())),
      };
}

class SubCategoryResponse {
  int id;
  String subcategoryName;
  String thumbnailUrl;
  num  startingPrice;

  SubCategoryResponse({
    required this.id,
    required this.subcategoryName,
    required this.thumbnailUrl,
    required this.startingPrice,
  });

  factory SubCategoryResponse.fromJson(Map<String, dynamic> json) =>
      SubCategoryResponse(
        id: json["id"],
        subcategoryName: json["subcategoryName"],
        thumbnailUrl: json["thumbnailUrl"],
        startingPrice: json["startingPrice"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "subcategoryName": subcategoryName,
        "thumbnailUrl": thumbnailUrl,
      };
}
