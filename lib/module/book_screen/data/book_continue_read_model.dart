class BookContinueReadModel {
  BookContinueReadModel({
    required this.continueReadingResponses,
  });

  final List<ContinueReadingResponse> continueReadingResponses;

  BookContinueReadModel copyWith({
    List<ContinueReadingResponse>? continueReadingResponses,
  }) {
    return BookContinueReadModel(
      continueReadingResponses:
          continueReadingResponses ?? this.continueReadingResponses,
    );
  }

  factory BookContinueReadModel.fromJson(Map<String, dynamic> json) {
    return BookContinueReadModel(
      continueReadingResponses: json["continueReadingResponses"] == null
          ? []
          : List<ContinueReadingResponse>.from(json["continueReadingResponses"]!
              .map((x) => ContinueReadingResponse.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "continueReadingResponses":
            continueReadingResponses.map((x) => x?.toJson()).toList(),
      };
}

class ContinueReadingResponse {
  ContinueReadingResponse({
    required this.id,
    required this.book,
    required this.chapterId,
    required this.chapterNumber,
    required this.resumeContent,
    required this.chapterName,
  });

  final int? id;
  final Book? book;
  final num? chapterId;
  final num? chapterNumber;
  final String? resumeContent;
  final String? chapterName;

  ContinueReadingResponse copyWith({
    int? id,
    Book? book,
    num? chapterId,
    num? chapterNumber,
    String? resumeContent,
    String? chapterName,
  }) {
    return ContinueReadingResponse(
      id: id ?? this.id,
      book: book ?? this.book,
      chapterId: chapterId ?? this.chapterId,
      chapterNumber: chapterNumber ?? this.chapterNumber,
      resumeContent: resumeContent ?? this.resumeContent,
      chapterName: chapterName ?? this.chapterName,
    );
  }

  factory ContinueReadingResponse.fromJson(Map<String, dynamic> json) {
    return ContinueReadingResponse(
      id: json["id"],
      book: json["book"] == null ? null : Book.fromJson(json["book"]),
      chapterId: json["chapterId"],
      chapterNumber: json["chapterNumber"],
      resumeContent: json["resumeContent"],
      chapterName: json['chapterName'],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "book": book?.toJson(),
        "chapterId": chapterId,
        "chapterNumber": chapterNumber,
        "resumeContent": resumeContent,
        "chapterName": chapterName,
      };
}

class Book {
  Book({
    required this.bookId,
    required this.bookName,
    required this.authorName,
    required this.thumbnailUrl,
    required this.favourite,
  });

  final num? bookId;
  final String? bookName;
  final String? authorName;
  final String? thumbnailUrl;
  final bool? favourite;

  Book copyWith({
    num? bookId,
    String? bookName,
    String? authorName,
    String? thumbnailUrl,
    bool? favourite,
  }) {
    return Book(
      bookId: bookId ?? this.bookId,
      bookName: bookName ?? this.bookName,
      authorName: authorName ?? this.authorName,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      favourite: favourite ?? this.favourite,
    );
  }

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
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
