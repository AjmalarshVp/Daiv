class BookPreviewModel {
  BookPreviewModel({
    required this.booksResponses,
  });

  final List<BooksResponse> booksResponses;

  BookPreviewModel copyWith({
    List<BooksResponse>? booksResponses,
  }) {
    return BookPreviewModel(
      booksResponses: booksResponses ?? this.booksResponses,
    );
  }

  factory BookPreviewModel.fromJson(Map<String, dynamic> json) {
    return BookPreviewModel(
      booksResponses: json["booksResponses"] == null
          ? []
          : List<BooksResponse>.from(
              json["booksResponses"]!.map((x) => BooksResponse.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "booksResponses": booksResponses.map((x) => x?.toJson()).toList(),
      };
}

class BooksResponse {
  BooksResponse({
    required this.bookId,
    required this.bookName,
    required this.authorName,
    required this.thumbnailUrl,
    required this.favourite,
    this.continueChapter,
  });

  final num? bookId;
  final String? bookName;
  final String? authorName;
  final String? thumbnailUrl;
  final bool? favourite;
  final num? continueChapter;

  BooksResponse copyWith({
    num? bookId,
    String? bookName,
    String? authorName,
    String? thumbnailUrl,
    bool? favorite,
  }) {
    return BooksResponse(
      bookId: bookId ?? this.bookId,
      bookName: bookName ?? this.bookName,
      authorName: authorName ?? this.authorName,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      favourite: favorite ?? this.favourite,
    );
  }

  factory BooksResponse.fromJson(Map<String, dynamic> json) {
    return BooksResponse(
      bookId: json["bookId"],
      bookName: json["bookName"],
      authorName: json["authorName"],
      thumbnailUrl: json["thumbnailUrl"],
      favourite: json["favourite"],
    );
  }

  Map<String, dynamic> toJson() => {
        "bookId": bookId,
        "bookName": bookName,
        "authorName": authorName,
        "thumbnailUrl": thumbnailUrl,
        "favourite": favourite,
      };
}
