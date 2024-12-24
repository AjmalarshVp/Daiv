class BookContentModel {
  BookContentModel({
    required this.bookId,
    required this.chapterId,
    required this.chapterNumber,
    required this.chapterName,
    required this.chapterContent,
  });

  final num? bookId;
  final num? chapterId;
  final num? chapterNumber;
  final String? chapterName;
  final String? chapterContent;

  BookContentModel copyWith({
    num? bookId,
    num? chapterId,
    num? chapterNumber,
    String? chapterName,
    String? chapterContent,
  }) {
    return BookContentModel(
      bookId: bookId ?? this.bookId,
      chapterId: chapterId ?? this.chapterId,
      chapterNumber: chapterNumber ?? this.chapterNumber,
      chapterName: chapterName ?? this.chapterName,
      chapterContent: chapterContent ?? this.chapterContent,
    );
  }

  factory BookContentModel.fromJson(Map<String, dynamic> json){
    return BookContentModel(
      bookId: json["bookId"],
      chapterId: json["chapterId"],
      chapterNumber: json["chapterNumber"],
      chapterName: json["chapterName"],
      chapterContent: json["chapterContent"],
    );
  }

  Map<String, dynamic> toJson() => {
    "bookId": bookId,
    "chapterId": chapterId,
    "chapterNumber": chapterNumber,
    "chapterName": chapterName,
    "chapterContent": chapterContent,
  };

}
