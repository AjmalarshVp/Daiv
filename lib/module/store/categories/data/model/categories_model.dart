class CategoriesModel {
  final List<Category> content;
  final int pageNumber;
  final int pageSize;
  final int totalElements;
  final int totalPages;
  final bool lastPage;

  CategoriesModel({
    required this.content,
    required this.pageNumber,
    required this.pageSize,
    required this.totalElements,
    required this.totalPages,
    required this.lastPage,
  });

  factory CategoriesModel.fromJson(Map<String, dynamic> json) =>
      CategoriesModel(
        content: List<Category>.from(
            json["content"].map((x) => Category.fromJson(x))),
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        lastPage: json["lastPage"],
      );
}

class Category {
  final int categoryId;
  final String icon;
  final String categoryName;

  Category({
    required this.categoryId,
    required this.icon,
    required this.categoryName,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        categoryId: json["categoryId"],
        icon: json["icon"] ?? "",
        categoryName: json["categoryName"],
      );
}
