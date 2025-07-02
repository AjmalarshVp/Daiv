class CategoryDetailModel {
  int id;
  String categoryName;
  String subCategoryNames;
  String subCategoryImageUrl;
  List<String> imagesUrl;
  String description;
  String specialDescription;
  String language;
  DateTime createdAt;
  DateTime updatedAt;
  final bool? favourite;

  CategoryDetailModel({
    required this.id,
    required this.categoryName,
    required this.subCategoryNames,
    required this.subCategoryImageUrl,
    required this.imagesUrl,
    required this.description,
    required this.specialDescription,
    required this.language,
    required this.createdAt,
    required this.updatedAt,
    this.favourite,
  });

  factory CategoryDetailModel.fromJson(Map<String, dynamic> json) =>
      CategoryDetailModel(
        id: json["id"],
        categoryName: json["categoryName"],
        subCategoryNames: json["subCategoryNames"],
        subCategoryImageUrl: json["subCategoryImageUrl"],
        imagesUrl: List<String>.from(json["imagesUrl"].map((x) => x)),
        description: json["description"],
        specialDescription: json["specialDescription"],
        language: json["language"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        favourite: json["favourite"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "categoryName": categoryName,
        "subCategoryNames": subCategoryNames,
        "subCategoryImageUrl": subCategoryImageUrl,
        "imagesUrl": List<dynamic>.from(imagesUrl.map((x) => x)),
        "description": description,
        "specialDescription": specialDescription,
        "language": language,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
        "favourite": favourite,
      };
}
