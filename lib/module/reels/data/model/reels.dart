class ReelsModel {
  final int totalElements;
  final int totalPages;
  final int size;
  final List<Content> content;
  final int number;
  final Sort sort;
  final int numberOfElements;
  final Pageable pageable;
  final bool first;
  final bool last;
  final bool empty;

  ReelsModel({
    required this.totalElements,
    required this.totalPages,
    required this.size,
    required this.content,
    required this.number,
    required this.sort,
    required this.numberOfElements,
    required this.pageable,
    required this.first,
    required this.last,
    required this.empty,
  });

  factory ReelsModel.fromJson(Map<String, dynamic> json) => ReelsModel(
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        size: json["size"],
        content:
            List<Content>.from(json["content"].map((x) => Content.fromJson(x))),
        number: json["number"],
        sort: Sort.fromJson(json["sort"]),
        numberOfElements: json["numberOfElements"],
        pageable: Pageable.fromJson(json["pageable"]),
        first: json["first"],
        last: json["last"],
        empty: json["empty"],
      );
}

class Content {
  final int id;
  final String description;
  final ReelsVideo reelsVideo;

  Content({
    required this.id,
    required this.description,
    required this.reelsVideo,
  });

  factory Content.fromJson(Map<String, dynamic> json) => Content(
        id: json["id"],
        description: json["description"],
        reelsVideo: ReelsVideo.fromJson(json["reelsVideo"]),
      );
}

class ReelsVideo {
  final String filePath;

  ReelsVideo({
    required this.filePath,
  });

  factory ReelsVideo.fromJson(Map<String, dynamic> json) => ReelsVideo(
        filePath: json["filePath"],
      );
}

class Pageable {
  final int offset;
  final Sort sort;
  final bool paged;
  final int pageNumber;
  final int pageSize;
  final bool unpaged;

  Pageable({
    required this.offset,
    required this.sort,
    required this.paged,
    required this.pageNumber,
    required this.pageSize,
    required this.unpaged,
  });

  factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
        offset: json["offset"],
        sort: Sort.fromJson(json["sort"]),
        paged: json["paged"],
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        unpaged: json["unpaged"],
      );
}

class Sort {
  final bool empty;
  final bool sorted;
  final bool unsorted;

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
}
