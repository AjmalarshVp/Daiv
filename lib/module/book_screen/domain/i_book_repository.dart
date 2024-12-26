import 'package:daiv/module/book_screen/data/about_book_model.dart';
import 'package:daiv/module/book_screen/data/book_category_model.dart';
import 'package:daiv/module/book_screen/data/book_chapter_model.dart';
import 'package:daiv/module/book_screen/data/book_content_model.dart';
import 'package:daiv/module/book_screen/data/book_continue_read_model.dart';
import 'package:daiv/module/book_screen/data/book_preview_model.dart';

abstract interface class IBookRepository {
  Future<BookCategoryModel> getBookCategories();
  Future<BookPreviewModel> getBookPreviewById(String id);
  Future<AboutBookModel> getAboutBook(String id);
  Future<BookChapterModel> getBookChapters(String id);
  Future<BookContentModel> getBookContent(String id);
  Future<BookContinueReadModel> getContinueReadBooks();
  Future<bool> addBookToFavorite(String bookId);
  Future<bool> removeBookFromFavorites(String bookId);
  Future<bool> addToContinueReading({
    required String bookId,
    required String chapterId,
    required String resumeContent,
  });
}
