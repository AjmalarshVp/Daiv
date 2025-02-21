class DeityModel {
  List<Deity> deity;
  Pageable pageable;
  int totalPages;
  int totalElements;
  bool last;
  int size;
  int number;
  Sort sort;
  int numberOfElements;
  bool first;
  bool empty;

  DeityModel({
    required this.deity,
    required this.pageable,
    required this.totalPages,
    required this.totalElements,
    required this.last,
    required this.size,
    required this.number,
    required this.sort,
    required this.numberOfElements,
    required this.first,
    required this.empty,
  });

  factory DeityModel.fromJson(Map<String, dynamic> json) => DeityModel(
        deity: List<Deity>.from(json["content"].map((x) => Deity.fromJson(x))),
        pageable: Pageable.fromJson(json["pageable"]),
        totalPages: json["totalPages"],
        totalElements: json["totalElements"],
        last: json["last"],
        size: json["size"],
        number: json["number"],
        sort: Sort.fromJson(json["sort"]),
        numberOfElements: json["numberOfElements"],
        first: json["first"],
        empty: json["empty"],
      );

  Map<String, dynamic> toJson() => {
        "content": List<dynamic>.from(deity.map((x) => x.toJson())),
        "pageable": pageable.toJson(),
        "totalPages": totalPages,
        "totalElements": totalElements,
        "last": last,
        "size": size,
        "number": number,
        "sort": sort.toJson(),
        "numberOfElements": numberOfElements,
        "first": first,
        "empty": empty,
      };
}

class Deity {
  int id;
  String title;
  String dietyFileUrl;
  bool userUploaded;
  String beejMantraUrl;
  String stotraUrl;

  Deity({
    required this.id,
    required this.title,
    required this.dietyFileUrl,
    required this.userUploaded,
    required this.stotraUrl,
    required this.beejMantraUrl,
  });

  factory Deity.fromJson(Map<String, dynamic> json) => Deity(
        id: json["id"],
        title: json["title"],
        dietyFileUrl: json["dietyFileUrl"],
        userUploaded: json["userUploaded"],
        beejMantraUrl: json["beejMantraUrl"],
        stotraUrl: json["stotraUrl"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "dietyFileUrl": dietyFileUrl,
        "userUploaded": userUploaded,
        "beejMantraUrl": beejMantraUrl,
        "stotraUrl": stotraUrl,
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
