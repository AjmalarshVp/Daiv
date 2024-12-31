class VideoItem {
  final String title;
  final String imageUrl;
  final String videoName;

  VideoItem(
      {required this.title, required this.imageUrl, required this.videoName});
}

class FavVideoModel {
  List<FavVideo> content;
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

  FavVideoModel({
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

  factory FavVideoModel.fromJson(Map<String, dynamic> json) => FavVideoModel(
        content: List<FavVideo>.from(
            json["content"].map((x) => FavVideo.fromJson(x))),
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

class FavVideo {
  int id;
  String title;
  String description;
  String categoryName;
  int categoryId;
  String videoUrl;
  String thumbNailUrl;
  bool favourite;
  int durationInSecs;

  FavVideo({
    required this.id,
    required this.title,
    required this.description,
    required this.categoryName,
    required this.categoryId,
    required this.videoUrl,
    required this.thumbNailUrl,
    required this.favourite,
    required this.durationInSecs,
  });

  factory FavVideo.fromJson(Map<String, dynamic> json) => FavVideo(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        categoryName: json["categoryName"],
        categoryId: json["categoryId"],
        videoUrl: json["videoUrl"],
        thumbNailUrl: json["thumbNailUrl"],
        favourite: json["favourite"],
        durationInSecs: json["durationInSecs"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "categoryName": categoryName,
        "categoryId": categoryId,
        "videoUrl": videoUrl,
        "thumbNailUrl": thumbNailUrl,
        "favourite": favourite,
        "durationInSecs": durationInSecs,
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
