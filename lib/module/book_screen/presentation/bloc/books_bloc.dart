import 'dart:math';

import 'package:daiv/module/book_screen/data/about_book_model.dart';
import 'package:daiv/module/book_screen/data/book_category_model.dart';
import 'package:daiv/module/book_screen/data/book_chapter_model.dart';
import 'package:daiv/module/book_screen/data/book_content_model.dart';
import 'package:daiv/module/book_screen/data/book_continue_read_model.dart';
import 'package:daiv/module/book_screen/data/book_preview_model.dart';
import 'package:daiv/module/book_screen/domain/i_book_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'books_event.dart';
part 'books_state.dart';

class BooksBloc extends Bloc<BooksEvent, BooksState> {
  final IBookRepository _bookRepository;

  BooksBloc(this._bookRepository) : super(BooksInitialState()) {
    on<GetAllBooksCategoriesEvent>(_getAllBooksCategories);
    on<GetBookPreviewByIdEvent>(_getBookPreviewByIdEvent);
    on<GetAboutBookEvent>(_getAboutBookEvent);
    on<GetChaptersOfBookEvent>(_getChaptersOfBookEvent);
    on<GetBookContentEvent>(_getBookContentEvent);
    on<GetContinueReadBooksEvent>(_getContinueReadBooksEvent);
    on<AddBookToFavoriteEvent>(_addBookToFavoriteEvent);
    on<RemoveBookFromFavoritesEvent>(_removeBookFromFavoritesEvent);
    on<AddToContinueReadingEvent>(_addToContinueReadingEvent);
  }

  void _getAllBooksCategories(
    GetAllBooksCategoriesEvent event,
    Emitter<BooksState> emit,
  ) async {
    emit(BooksLoadingState());
    try {
      final res = await _bookRepository.getBookCategories();
      return emit(BookCategoriesLoadedState(res));
    } catch (e) {
      return emit(BookCategoriesErrorLoadingState(e.toString()));
    }
  }

  void _getBookPreviewByIdEvent(
    GetBookPreviewByIdEvent event,
    Emitter<BooksState> emit,
  ) async {
    emit(BooksLoadingState());
    try {
      Map<int, BookPreviewModel> booksByCategory = {};
      for (var i in event.categories) {
        final res =
            await _bookRepository.getBookPreviewById(i.categoryId.toString());
        booksByCategory[i.categoryId!.toInt()] = res;
      }
      print('response map is -> $booksByCategory');
      return emit(BookPreviewByIdLoadedState(booksByCategory));
    } catch (e) {
      return emit(BookPreviewByIdErrorLoadingState(e.toString()));
    }
  }

  void _getAboutBookEvent(
    GetAboutBookEvent event,
    Emitter<BooksState> emit,
  ) async {
    try {
      final res = await _bookRepository.getAboutBook(event.id);
      return emit(AboutBookLoadedState(res));
    } catch (e) {
      return emit(AboutBookErrorLoadingState(e.toString()));
    }
  }

  void _getChaptersOfBookEvent(
    GetChaptersOfBookEvent event,
    Emitter<BooksState> emit,
  ) async {
    try {
      final res = await _bookRepository.getBookChapters(event.id);
      return emit(BookChaptersLoadedState(res));
    } catch (e) {
      return emit(BookChaptersErrorLoadingState(e.toString()));
    }
  }

  void _getBookContentEvent(
    GetBookContentEvent event,
    Emitter<BooksState> emit,
  ) async {
    try {
      final res = await _bookRepository.getBookContent(event.id);
      return emit(BookContentLoadedState(res));
    } catch (e) {
      return emit(ErrorLoadingBookContentState(e.toString()));
    }
  }

  void _getContinueReadBooksEvent(
    GetContinueReadBooksEvent event,
    Emitter<BooksState> emit,
  ) async {
    try {
      final res = await _bookRepository.getContinueReadBooks();
      return emit(ContinueReadBooksFetchedState(res));
    } catch (e) {
      return;
    }
  }

  void _addBookToFavoriteEvent(
    AddBookToFavoriteEvent event,
    Emitter<BooksState> emit,
  ) async {
    try {
      await _bookRepository.addBookToFavorite(event.bookId);
    } catch (e) {
      return;
    }
  }

  void _removeBookFromFavoritesEvent(
    RemoveBookFromFavoritesEvent event,
    Emitter<BooksState> emit,
  ) async {
    try {
      await _bookRepository.removeBookFromFavorites(event.bookId);
    } catch (e) {
      return;
    }
  }

  void _addToContinueReadingEvent(
    AddToContinueReadingEvent event,
    Emitter<BooksState> emit,
  ) async {
    try {
      final res = await _bookRepository.addToContinueReading(
        bookId: event.bookId,
        chapterId: event.chapterId,
        resumeContent: event.resumeContent,
      );
    } catch (e) {}
  }
}
