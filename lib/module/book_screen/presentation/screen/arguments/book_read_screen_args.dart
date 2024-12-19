import 'package:daiv/module/book_screen/data/book_chapter_model.dart';

class BookReadScreenArgs {
  final String bookName;
  final Chapter chapter;

  BookReadScreenArgs({
    required this.bookName,
    required this.chapter,
  });
}
