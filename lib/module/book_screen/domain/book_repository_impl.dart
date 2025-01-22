import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/book_screen/data/about_book_model.dart';
import 'package:daiv/module/book_screen/data/book_category_model.dart';
import 'package:daiv/module/book_screen/data/book_chapter_model.dart';
import 'package:daiv/module/book_screen/data/book_content_model.dart';
import 'package:daiv/module/book_screen/data/book_continue_read_model.dart';
import 'package:daiv/module/book_screen/data/book_preview_model.dart';
import 'package:daiv/module/book_screen/domain/i_book_repository.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

final class BookRepositoryImpl implements IBookRepository {
  final _netWorkService = NetworkService();

  @override
  Future<BookCategoryModel> getBookCategories() async {
    final res = await _netWorkService.get(
      endpoint: ApiEndPoints.getBookCategories,
    );
    return BookCategoryModel.fromJson(res.body);
  }

  @override
  Future<BookPreviewModel> getBookPreviewById(String id) async {
    final res = await _netWorkService.get(
      endpoint: '${ApiEndPoints.getBookPreviewById}/$id',
    );
    return BookPreviewModel.fromJson(res.body);
  }

  @override
  Future<AboutBookModel> getAboutBook(String id) async {
    final res = await _netWorkService.get(
      endpoint: '${ApiEndPoints.getAboutBook}$id/details',
    );
    return AboutBookModel.fromJson(res.body);
  }

  @override
  Future<BookChapterModel> getBookChapters(String id) async {
    final res = await _netWorkService.get(
      endpoint: '${ApiEndPoints.getAboutBook}$id/chapters',
    );
    return BookChapterModel.fromJson(res.body);
  }

  @override
  Future<BookContentModel> getBookContent(String id) async {
    final res = await _netWorkService.get(
      endpoint: '${ApiEndPoints.getBookContent}$id',
    );
    return BookContentModel.fromJson(res.body);
  }

  @override
  Future<BookContinueReadModel> getContinueReadBooks() async {
    final res = await _netWorkService.get(
      endpoint: ApiEndPoints.continueBookRead,
    );
    return BookContinueReadModel.fromJson(res.body);
  }

  @override
  Future<bool> addBookToFavorite(String bookId) async {
    final res = await _netWorkService
        .post(endpoint: ApiEndPoints.addBookFavorite, queryParameters: {
      'bookId': bookId,
    });
    return res.code == 200;
  }

  @override
  Future<bool> removeBookFromFavorites(String bookId) async {
    final res = await _netWorkService.delete(
      endpoint: '${ApiEndPoints.removeBookFavorite}$bookId',
    );
    return res.code == 200;
  }

  @override
  Future<bool> addToContinueReading({
    required String bookId,
    required String chapterId,
    required String resumeContent,
  }) async {
    final res = await _netWorkService.post(
      endpoint: ApiEndPoints.addBookToContinueReading,
      data: {
        'bookId': bookId,
        'chapterId': chapterId,
        'resumeContent': resumeContent,
      },
    );
    return res.code == 200;
  }
}
