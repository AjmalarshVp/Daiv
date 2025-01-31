part of 'books_bloc.dart';

sealed class BooksState extends Equatable {
  @override
  List<Object> get props => [];
}

final class BooksInitialState extends BooksState {}

final class BooksLoadingState extends BooksState {}

final class BookCategoriesErrorLoadingState extends BooksState {
  final String error;

  BookCategoriesErrorLoadingState(this.error);
}

final class BookCategoriesLoadedState extends BooksState {
  final BookCategoryModel categories;

  BookCategoriesLoadedState(this.categories);

  @override
  List<Object> get props => [Random().nextDouble()];
}

final class BookPreviewByIdLoadedState extends BooksState {
  final Map<int, BookPreviewModel> booksByCategory;

  BookPreviewByIdLoadedState(this.booksByCategory);
}

final class BookPreviewByIdErrorLoadingState extends BooksState {
  final String error;

  BookPreviewByIdErrorLoadingState(this.error);
}

final class AboutBookLoadedState extends BooksState {
  final AboutBookModel aboutBook;

  AboutBookLoadedState(this.aboutBook);
}

final class AboutBookErrorLoadingState extends BooksState {
  final String error;

  AboutBookErrorLoadingState(this.error);
}

final class BookChaptersLoadedState extends BooksState {
  final BookChapterModel bookChapter;

  BookChaptersLoadedState(this.bookChapter);
}

final class BookChaptersErrorLoadingState extends BooksState {
  final String error;

  BookChaptersErrorLoadingState(this.error);
}

final class BookContentLoadedState extends BooksState {
  final BookContentModel bookContent;

  BookContentLoadedState(this.bookContent);
}

final class ErrorLoadingBookContentState extends BooksState {
  final String error;

  ErrorLoadingBookContentState(this.error);
}

final class ContinueReadBooksFetchedState extends BooksState {
  final BookContinueReadModel continueReadBooks;

  ContinueReadBooksFetchedState(this.continueReadBooks);
}
