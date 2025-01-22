part of 'books_bloc.dart';

sealed class BooksEvent {}

final class GetAllBooksCategoriesEvent extends BooksEvent {}

final class GetBookPreviewByIdEvent extends BooksEvent {
  final List<Content> categories;

  GetBookPreviewByIdEvent(this.categories);
}

final class GetAboutBookEvent extends BooksEvent {
  final String id;

  GetAboutBookEvent(this.id);
}

final class GetChaptersOfBookEvent extends BooksEvent {
  final String id;

  GetChaptersOfBookEvent(this.id);
}

final class GetBookContentEvent extends BooksEvent {
  final String id;

  GetBookContentEvent(this.id);
}

final class AddToContinueReadingEvent extends BooksEvent {
  final String bookId;
  final String chapterId;
  final String resumeContent;

  AddToContinueReadingEvent({
    required this.bookId,
    required this.chapterId,
    required this.resumeContent,
  });
}

final class GetContinueReadBooksEvent extends BooksEvent {}

final class AddBookToFavoriteEvent extends BooksEvent {
  final String bookId;

  AddBookToFavoriteEvent(this.bookId);
}

final class RemoveBookFromFavoritesEvent extends BooksEvent {
  final String bookId;

  RemoveBookFromFavoritesEvent(this.bookId);
}
