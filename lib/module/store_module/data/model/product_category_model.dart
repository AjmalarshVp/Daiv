// class ProductCategoryModel {
//   final List<ProductCategory> content;
//   final int pageNumber;
//   final int pageSize;
//   final int totalElements;
//   final int totalPages;
//   final bool lastPage;
//
//   ProductCategoryModel({
//     required this.content,
//     required this.pageNumber,
//     required this.pageSize,
//     required this.totalElements,
//     required this.totalPages,
//     required this.lastPage,
//   });
//
//   factory ProductCategoryModel.fromJson(Map<String, dynamic> json) =>
//       ProductCategoryModel(
//         content: List<ProductCategory>.from(
//             json["content"].map((x) => ProductCategory.fromJson(x))),
//         pageNumber: json["pageNumber"],
//         pageSize: json["pageSize"],
//         totalElements: json["totalElements"],
//         totalPages: json["totalPages"],
//         lastPage: json["lastPage"],
//       );
// }
//
// class ProductCategory {
//   final int categoryId;
//   final String icon;
//   final FileClass file;
//   final String categoryName;
//
//   ProductCategory({
//     required this.categoryId,
//     required this.icon,
//     required this.file,
//     required this.categoryName,
//   });
//
//   factory ProductCategory.fromJson(Map<String, dynamic> json) =>
//       ProductCategory(
//         categoryId: json["categoryId"],
//         icon: json["icon"],
//         file: FileClass.fromJson(json["file"]),
//         categoryName: json["categoryName"],
//       );
// }
//
// class FileClass {
//   final String filePath;
//
//   FileClass({
//     required this.filePath,
//   });
//
//   factory FileClass.fromJson(Map<String, dynamic> json) => FileClass(
//         filePath: json["filePath"],
//       );
// }
