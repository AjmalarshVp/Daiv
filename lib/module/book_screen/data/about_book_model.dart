class AboutBookModel {
  AboutBookModel({
    required this.bookId,
    required this.bookName,
    required this.authorName,
    required this.thumbnailUrl,
    required this.coverImageUrl,
    required this.about,
  });

  final num? bookId;
  final String? bookName;
  final String? authorName;
  final String? thumbnailUrl;
  final String? coverImageUrl;
  final String? about;

  AboutBookModel copyWith({
    num? bookId,
    String? bookName,
    String? authorName,
    String? thumbnailUrl,
    String? coverImageUrl,
    String? about,
  }) {
    return AboutBookModel(
      bookId: bookId ?? this.bookId,
      bookName: bookName ?? this.bookName,
      authorName: authorName ?? this.authorName,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      about: about ?? this.about,
    );
  }

  factory AboutBookModel.fromJson(Map<String, dynamic> json){
    return AboutBookModel(
      bookId: json["bookId"],
      bookName: json["bookName"],
      authorName: json["authorName"],
      thumbnailUrl: json["thumbnailUrl"],
      coverImageUrl: json["coverImageUrl"],
      about: json["about"],
    );
  }

  Map<String, dynamic> toJson() => {
    "bookId": bookId,
    "bookName": bookName,
    "authorName": authorName,
    "thumbnailUrl": thumbnailUrl,
    "coverImageUrl": coverImageUrl,
    "about": about,
  };

}