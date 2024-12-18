class BookChapterModel {
  BookChapterModel({
    required this.chapters,
  });

  final List<Chapter> chapters;

  BookChapterModel copyWith({
    List<Chapter>? chapters,
  }) {
    return BookChapterModel(
      chapters: chapters ?? this.chapters,
    );
  }

  factory BookChapterModel.fromJson(Map<String, dynamic> json){
    return BookChapterModel(
      chapters: json["chapters"] == null ? [] : List<Chapter>.from(json["chapters"]!.map((x) => Chapter.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
    "chapters": chapters.map((x) => x?.toJson()).toList(),
  };

}

class Chapter {
  Chapter({
    required this.chapterId,
    required this.chapterNumber,
    required this.chapterName,
  });

  final num? chapterId;
  final num? chapterNumber;
  final String? chapterName;

  Chapter copyWith({
    num? chapterId,
    num? chapterNumber,
    String? chapterName,
  }) {
    return Chapter(
      chapterId: chapterId ?? this.chapterId,
      chapterNumber: chapterNumber ?? this.chapterNumber,
      chapterName: chapterName ?? this.chapterName,
    );
  }

  factory Chapter.fromJson(Map<String, dynamic> json){
    return Chapter(
      chapterId: json["chapterId"],
      chapterNumber: json["chapterNumber"],
      chapterName: json["chapterName"],
    );
  }

  Map<String, dynamic> toJson() => {
    "chapterId": chapterId,
    "chapterNumber": chapterNumber,
    "chapterName": chapterName,
  };

}
