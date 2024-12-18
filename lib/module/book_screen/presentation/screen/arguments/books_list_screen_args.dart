import 'package:daiv/module/book_screen/data/book_preview_model.dart';

class BooksListScreenArgs {
  final String categoryName;
  final List<BooksResponse> bookPreview;

  BooksListScreenArgs({
    required this.categoryName,
    required this.bookPreview,
  });
}
