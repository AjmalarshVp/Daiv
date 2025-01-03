class SubCategoriesModel {
  final List<SubCategory> content;
  final int pageNumber;
  final int pageSize;
  final int totalElements;
  final int totalPages;
  final bool lastPage;

  SubCategoriesModel({
    required this.content,
    required this.pageNumber,
    required this.pageSize,
    required this.totalElements,
    required this.totalPages,
    required this.lastPage,
  });

  factory SubCategoriesModel.fromJson(Map<String, dynamic> json) =>
      SubCategoriesModel(
        content: List<SubCategory>.from(
            json["content"].map((x) => SubCategory.fromJson(x))),
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        lastPage: json["lastPage"],
      );
}

class SubCategory {
  final int subCategoryId;
  final String icon;
  final String subCategoryName;

  SubCategory({
    required this.subCategoryId,
    required this.icon,
    required this.subCategoryName,
  });

  factory SubCategory.fromJson(Map<String, dynamic> json) => SubCategory(
        subCategoryId: json["subCategoryId"],
        icon: json["icon"],
        subCategoryName: json["subCategoryName"],
      );
}
