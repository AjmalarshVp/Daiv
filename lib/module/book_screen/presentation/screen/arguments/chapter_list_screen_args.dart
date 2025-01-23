class ChapterScreenArgs {
  final String bookId;
  final String bookName;
  final num? continueChapter;

  ChapterScreenArgs({
    required this.bookId,
    required this.bookName,
    this.continueChapter,
  });
}
