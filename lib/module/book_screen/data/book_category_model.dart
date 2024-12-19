class BookCategoryModel {
  BookCategoryModel({
    required this.content,
    required this.pageNumber,
    required this.pageSize,
    required this.totalElements,
    required this.totalPages,
    required this.lastPage,
  });

  final List<Content> content;
  final num? pageNumber;
  final num? pageSize;
  final num? totalElements;
  final num? totalPages;
  final bool? lastPage;

  BookCategoryModel copyWith({
    List<Content>? content,
    num? pageNumber,
    num? pageSize,
    num? totalElements,
    num? totalPages,
    bool? lastPage,
  }) {
    return BookCategoryModel(
      content: content ?? this.content,
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
      totalElements: totalElements ?? this.totalElements,
      totalPages: totalPages ?? this.totalPages,
      lastPage: lastPage ?? this.lastPage,
    );
  }

  factory BookCategoryModel.fromJson(Map<String, dynamic> json) {
    return BookCategoryModel(
      content: json["content"] == null
          ? []
          : List<Content>.from(
              json["content"]!.map((x) => Content.fromJson(x))),
      pageNumber: json["pageNumber"],
      pageSize: json["pageSize"],
      totalElements: json["totalElements"],
      totalPages: json["totalPages"],
      lastPage: json["lastPage"],
    );
  }

  Map<String, dynamic> toJson() => {
        "content": content.map((x) => x.toJson()).toList(),
        "pageNumber": pageNumber,
        "pageSize": pageSize,
        "totalElements": totalElements,
        "totalPages": totalPages,
        "lastPage": lastPage,
      };
}

class Content {
  Content({
    required this.categoryId,
    required this.categoryName,
  });

  final num? categoryId;
  final String? categoryName;

  Content copyWith({
    num? categoryId,
    String? categoryName,
  }) {
    return Content(
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
    );
  }

  factory Content.fromJson(Map<String, dynamic> json) {
    return Content(
      categoryId: json["categoryId"],
      categoryName: json["categoryName"],
    );
  }

  Map<String, dynamic> toJson() => {
        "categoryId": categoryId,
        "categoryName": categoryName,
      };
}
