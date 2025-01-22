import 'dart:convert';

class BookSearchModel {
  final List<BookSearch>? content;
  final Pageable? pageable;
  final bool? last;
  final int? totalElements;
  final int? totalPages;
  final int? size;
  final int? number;
  final Sort? sort;
  final bool? first;
  final int? numberOfElements;
  final bool? empty;

  BookSearchModel({
    this.content,
    this.pageable,
    this.last,
    this.totalElements,
    this.totalPages,
    this.size,
    this.number,
    this.sort,
    this.first,
    this.numberOfElements,
    this.empty,
  });

  factory BookSearchModel.fromRawJson(String str) =>
      BookSearchModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BookSearchModel.fromJson(Map<String, dynamic> json) =>
      BookSearchModel(
        content: json["content"] == null
            ? []
            : List<BookSearch>.from(
                json["content"]!.map((x) => BookSearch.fromJson(x))),
        pageable: json["pageable"] == null
            ? null
            : Pageable.fromJson(json["pageable"]),
        last: json["last"],
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        size: json["size"],
        number: json["number"],
        sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
        first: json["first"],
        numberOfElements: json["numberOfElements"],
        empty: json["empty"],
      );

  Map<String, dynamic> toJson() => {
        "content": content == null
            ? []
            : List<dynamic>.from(content!.map((x) => x.toJson())),
        "pageable": pageable?.toJson(),
        "last": last,
        "totalElements": totalElements,
        "totalPages": totalPages,
        "size": size,
        "number": number,
        "sort": sort?.toJson(),
        "first": first,
        "numberOfElements": numberOfElements,
        "empty": empty,
      };
}

class BookSearch {
  final List<BooksResponse>? booksResponses;

  BookSearch({
    this.booksResponses,
  });

  factory BookSearch.fromRawJson(String str) =>
      BookSearch.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BookSearch.fromJson(Map<String, dynamic> json) => BookSearch(
        booksResponses: json["booksResponses"] == null
            ? []
            : List<BooksResponse>.from(
                json["booksResponses"]!.map((x) => BooksResponse.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "booksResponses": booksResponses == null
            ? []
            : List<dynamic>.from(booksResponses!.map((x) => x.toJson())),
      };
}

class BooksResponse {
  final int? bookId;
  final String? bookName;
  final String? authorName;
  final String? thumbnailUrl;
  final bool? favourite;

  BooksResponse({
    this.bookId,
    this.bookName,
    this.authorName,
    this.thumbnailUrl,
    this.favourite,
  });

  factory BooksResponse.fromRawJson(String str) =>
      BooksResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BooksResponse.fromJson(Map<String, dynamic> json) => BooksResponse(
        bookId: json["bookId"],
        bookName: json["bookName"],
        authorName: json["authorName"],
        thumbnailUrl: json["thumbnailUrl"],
        favourite: json["favourite"],
      );

  Map<String, dynamic> toJson() => {
        "bookId": bookId,
        "bookName": bookName,
        "authorName": authorName,
        "thumbnailUrl": thumbnailUrl,
        "favourite": favourite,
      };
}

class Pageable {
  final int? offset;
  final Sort? sort;
  final bool? paged;
  final int? pageNumber;
  final int? pageSize;
  final bool? unpaged;

  Pageable({
    this.offset,
    this.sort,
    this.paged,
    this.pageNumber,
    this.pageSize,
    this.unpaged,
  });

  factory Pageable.fromRawJson(String str) =>
      Pageable.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
        offset: json["offset"],
        sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
        paged: json["paged"],
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        unpaged: json["unpaged"],
      );

  Map<String, dynamic> toJson() => {
        "offset": offset,
        "sort": sort?.toJson(),
        "paged": paged,
        "pageNumber": pageNumber,
        "pageSize": pageSize,
        "unpaged": unpaged,
      };
}

class Sort {
  final bool? empty;
  final bool? sorted;
  final bool? unsorted;

  Sort({
    this.empty,
    this.sorted,
    this.unsorted,
  });

  factory Sort.fromRawJson(String str) => Sort.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Sort.fromJson(Map<String, dynamic> json) => Sort(
        empty: json["empty"],
        sorted: json["sorted"],
        unsorted: json["unsorted"],
      );

  Map<String, dynamic> toJson() => {
        "empty": empty,
        "sorted": sorted,
        "unsorted": unsorted,
      };
}
