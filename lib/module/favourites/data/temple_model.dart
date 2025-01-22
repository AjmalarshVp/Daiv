class TempleItem {
  final String imageUrl;
  final String templeName;
  final String deityName;
  final double rating;
  final String location;

  TempleItem({
    required this.imageUrl,
    required this.templeName,
    required this.deityName,
    required this.rating,
    required this.location,
  });
}

class FavTempleModel {
  List<FavTemple> content;
  Pageable pageable;
  int totalElements;
  int totalPages;
  bool last;
  int size;
  int number;
  Sort sort;
  int numberOfElements;
  bool first;
  bool empty;

  FavTempleModel({
    required this.content,
    required this.pageable,
    required this.totalElements,
    required this.totalPages,
    required this.last,
    required this.size,
    required this.number,
    required this.sort,
    required this.numberOfElements,
    required this.first,
    required this.empty,
  });

  factory FavTempleModel.fromJson(Map<String, dynamic> json) => FavTempleModel(
        content: List<FavTemple>.from(
            json["content"].map((x) => FavTemple.fromJson(x))),
        pageable: Pageable.fromJson(json["pageable"]),
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        last: json["last"],
        size: json["size"],
        number: json["number"],
        sort: Sort.fromJson(json["sort"]),
        numberOfElements: json["numberOfElements"],
        first: json["first"],
        empty: json["empty"],
      );

  Map<String, dynamic> toJson() => {
        "content": List<dynamic>.from(content.map((x) => x.toJson())),
        "pageable": pageable.toJson(),
        "totalElements": totalElements,
        "totalPages": totalPages,
        "last": last,
        "size": size,
        "number": number,
        "sort": sort.toJson(),
        "numberOfElements": numberOfElements,
        "first": first,
        "empty": empty,
      };
}

class FavTemple {
  int id;
  String templeName;
  String templeThumbnail;
  String mainDeityName;
  String city;

  FavTemple({
    required this.id,
    required this.templeName,
    required this.templeThumbnail,
    required this.mainDeityName,
    required this.city,
  });

  factory FavTemple.fromJson(Map<String, dynamic> json) => FavTemple(
        id: json["id"],
        templeName: json["templeName"],
        templeThumbnail: json["templeThumbnail"],
        mainDeityName: json["mainDeityName"],
        city: json["city"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "templeName": templeName,
        "templeThumbnail": templeThumbnail,
        "mainDeityName": mainDeityName,
        "city": city,
      };
}

class Pageable {
  int pageNumber;
  int pageSize;
  Sort sort;
  int offset;
  bool paged;
  bool unpaged;

  Pageable({
    required this.pageNumber,
    required this.pageSize,
    required this.sort,
    required this.offset,
    required this.paged,
    required this.unpaged,
  });

  factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        sort: Sort.fromJson(json["sort"]),
        offset: json["offset"],
        paged: json["paged"],
        unpaged: json["unpaged"],
      );

  Map<String, dynamic> toJson() => {
        "pageNumber": pageNumber,
        "pageSize": pageSize,
        "sort": sort.toJson(),
        "offset": offset,
        "paged": paged,
        "unpaged": unpaged,
      };
}

class Sort {
  bool empty;
  bool sorted;
  bool unsorted;

  Sort({
    required this.empty,
    required this.sorted,
    required this.unsorted,
  });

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
