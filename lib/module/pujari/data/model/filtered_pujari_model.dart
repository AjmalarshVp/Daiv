class FilteredPujariModel {
  List<PujariContent> content;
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

  FilteredPujariModel({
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

  factory FilteredPujariModel.fromJson(Map<String, dynamic> json) =>
      FilteredPujariModel(
        content: List<PujariContent>.from(
            json["content"].map((x) => PujariContent.fromJson(x))),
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

class PujariContent {
  int id;
  String purohitName;
  String profilePictureUrl;
  String city;
  int avgRating;
  int raingCount;
  String experience;
  bool favourite;

  PujariContent({
    required this.id,
    required this.purohitName,
    required this.profilePictureUrl,
    required this.city,
    required this.avgRating,
    required this.raingCount,
    required this.experience,
    required this.favourite,
  });

  factory PujariContent.fromJson(Map<String, dynamic> json) => PujariContent(
        id: json["id"],
        purohitName: json["purohitName"],
        profilePictureUrl: json["profilePictureUrl"] ?? '',
        city: json["city"],
        avgRating: json["avgRating"],
        raingCount: json["raingCount"],
        experience: json["experience"] ?? '',
        favourite: json["favourite"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "purohitName": purohitName,
        "profilePictureUrl": profilePictureUrl,
        "city": city,
        "avgRating": avgRating,
        "raingCount": raingCount,
        "experience": experience,
        "favourite": favourite,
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
