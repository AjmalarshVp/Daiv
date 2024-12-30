class ProductSubCategoryModel {
  final List<ProductSubCategory> content;
  final int pageNumber;
  final int pageSize;
  final int totalElements;
  final int totalPages;
  final bool lastPage;

  ProductSubCategoryModel({
    required this.content,
    required this.pageNumber,
    required this.pageSize,
    required this.totalElements,
    required this.totalPages,
    required this.lastPage,
  });

  factory ProductSubCategoryModel.fromJson(Map<String, dynamic> json) =>
      ProductSubCategoryModel(
        content: List<ProductSubCategory>.from(
            json["content"].map((x) => ProductSubCategory.fromJson(x))),
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        lastPage: json["lastPage"],
      );
}

class ProductSubCategory {
  final int subCategoryId;
  final String icon;
  final FileClass file;
  final String subCategoryName;

  ProductSubCategory({
    required this.subCategoryId,
    required this.icon,
    required this.file,
    required this.subCategoryName,
  });

  factory ProductSubCategory.fromJson(Map<String, dynamic> json) =>
      ProductSubCategory(
        subCategoryId: json["subCategoryId"],
        icon: json["icon"],
        file: FileClass.fromJson(json["file"]),
        subCategoryName: json["subCategoryName"],
      );
}

class FileClass {
  final String filePath;

  FileClass({
    required this.filePath,
  });

  factory FileClass.fromJson(Map<String, dynamic> json) => FileClass(
        filePath: json["filePath"],
      );
}
