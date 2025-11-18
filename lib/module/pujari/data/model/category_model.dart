class PujariCategoryModel {
  List<Response> response;

  PujariCategoryModel({
    required this.response,
  });

  factory PujariCategoryModel.fromJson(Map<String, dynamic> json) =>
      PujariCategoryModel(
        response: List<Response>.from(
            json["response"].map((x) => Response.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "response": List<dynamic>.from(response.map((x) => x.toJson())),
      };
}

class Response {
  int categoryId;
  String categoryName;
  List<SubCategory> subCategories;

  Response({
    required this.categoryId,
    required this.categoryName,
    required this.subCategories,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
        categoryId: json["categoryId"],
        categoryName: json["categoryName"],
        subCategories: List<SubCategory>.from(
            json["subCategories"].map((x) => SubCategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "categoryId": categoryId,
        "categoryName": categoryName,
        "subCategories":
            List<dynamic>.from(subCategories.map((x) => x.toJson())),
      };
}

class SubCategory {
  int subCategoryId;
  String subCategoryName;
  String imageUrl;
  double startingPrice;

  SubCategory(
      {required this.subCategoryId,
      required this.subCategoryName,
      required this.imageUrl,
      required this.startingPrice});

  factory SubCategory.fromJson(Map<String, dynamic> json) => SubCategory(
        subCategoryId: json["subCategoryId"],
        subCategoryName: json["subCategoryName"],
        imageUrl: json["imageUrl"],
        startingPrice: json["startingPrice"],
      );

  Map<String, dynamic> toJson() => {
        "subCategoryId": subCategoryId,
        "subCategoryName": subCategoryName,
        "imageUrl": imageUrl,
      };
}
