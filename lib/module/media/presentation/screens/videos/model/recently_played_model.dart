class RecentlyPlayedModel {
  List<RecentlyPlayedContent> content;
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

  RecentlyPlayedModel({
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

  factory RecentlyPlayedModel.fromJson(Map<String, dynamic> json) =>
      RecentlyPlayedModel(
        content: List<RecentlyPlayedContent>.from(
            json["content"].map((x) => RecentlyPlayedContent.fromJson(x))),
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

class RecentlyPlayedContent {
  int videoId;
  String title;
  String s3VideoPath;
  String s3ThumbPath;
  DateTime lastPlayedAt;
  int playedDurationInSecs;
  bool favourite;

  RecentlyPlayedContent({
    required this.videoId,
    required this.title,
    required this.s3VideoPath,
    required this.s3ThumbPath,
    required this.lastPlayedAt,
    required this.playedDurationInSecs,
    required this.favourite,
  });

  factory RecentlyPlayedContent.fromJson(Map<String, dynamic> json) =>
      RecentlyPlayedContent(
          videoId: json["videoId"],
          title: json["title"],
          s3VideoPath: json["s3VideoPath"],
          s3ThumbPath: json["s3ThumbPath"],
          lastPlayedAt: DateTime.parse(json["lastPlayedAt"]),
          playedDurationInSecs: json["playedDurationInSecs"],
          favourite: json['favourite']);

  Map<String, dynamic> toJson() => {
        "videoId": videoId,
        "title": title,
        "s3VideoPath": s3VideoPath,
        "s3ThumbPath": s3ThumbPath,
        "lastPlayedAt": lastPlayedAt.toIso8601String(),
        "playedDurationInSecs": playedDurationInSecs,
        "favourite": favourite,
      };
}

class Pageable {
  int pageNumber;
  int pageSize;
  Sort sort;
  int offset;
  bool unpaged;
  bool paged;

  Pageable({
    required this.pageNumber,
    required this.pageSize,
    required this.sort,
    required this.offset,
    required this.unpaged,
    required this.paged,
  });

  factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        sort: Sort.fromJson(json["sort"]),
        offset: json["offset"],
        unpaged: json["unpaged"],
        paged: json["paged"],
      );

  Map<String, dynamic> toJson() => {
        "pageNumber": pageNumber,
        "pageSize": pageSize,
        "sort": sort.toJson(),
        "offset": offset,
        "unpaged": unpaged,
        "paged": paged,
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
