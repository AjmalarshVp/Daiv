
class FavBookModel {
  List<FavouriteBook> favourites;

  FavBookModel({
    required this.favourites,
  });

  factory FavBookModel.fromJson(Map<String, dynamic> json) => FavBookModel(
        favourites: List<FavouriteBook>.from(
            json["favourites"].map((x) => FavouriteBook.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "favourites": List<dynamic>.from(favourites.map((x) => x.toJson())),
      };
}

class FavouriteBook {
  int favouriteId;
  int bookId;
  String bookName;
  String authorName;
  String thumbnailUrl;

  FavouriteBook({
    required this.favouriteId,
    required this.bookId,
    required this.bookName,
    required this.authorName,
    required this.thumbnailUrl,
  });

  factory FavouriteBook.fromJson(Map<String, dynamic> json) => FavouriteBook(
        favouriteId: json["favouriteId"],
        bookId: json["bookId"],
        bookName: json["bookName"],
        authorName: json["authorName"],
        thumbnailUrl: json["thumbnailUrl"],
      );

  Map<String, dynamic> toJson() => {
        "favouriteId": favouriteId,
        "bookId": bookId,
        "bookName": bookName,
        "authorName": authorName,
        "thumbnailUrl": thumbnailUrl,
      };
}
