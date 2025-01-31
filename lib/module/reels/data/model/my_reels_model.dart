class MyReelsModel {
  final int totalElements;
  final int totalPages;
  final int size;
  final List<MyReelContent> content;
  final int number;
  final Sort sort;
  final int numberOfElements;
  final Pageable pageable;
  final bool first;
  final bool last;
  final bool empty;

  MyReelsModel({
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

  factory MyReelsModel.fromJson(Map<String, dynamic> json) => MyReelsModel(
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        size: json["size"],
        content: List<MyReelContent>.from(
            json["content"].map((x) => MyReelContent.fromJson(x))),
        number: json["number"],
        sort: Sort.fromJson(json["sort"]),
        numberOfElements: json["numberOfElements"],
        pageable: Pageable.fromJson(json["pageable"]),
        first: json["first"],
        last: json["last"],
        empty: json["empty"],
      );
}

class MyReelContent {
  final int id;
  final String description;
  final MyReelsVideo reelsVideo;
  final String fullName;
  final String profilePicturePath;
  final int likeCount;
  final bool isLiked;

  MyReelContent(
      {required this.id,
      required this.description,
      required this.reelsVideo,
      required this.fullName,
      required this.profilePicturePath,
      required this.likeCount,
      required this.isLiked});

  factory MyReelContent.fromJson(Map<String, dynamic> json) => MyReelContent(
        id: json["id"],
        description: json["description"],
        reelsVideo: MyReelsVideo.fromJson(json["reelsVideo"]),
        fullName: json["fullName"],
        profilePicturePath: json["profilePicturePath"] ??
            'https://images.unsplash.com/photo-1511367461989-f85a21fda167',
        likeCount: json["likeCount"],
        isLiked: json["liked"],
      );
}

class MyReelsVideo {
  final String filePath;

  MyReelsVideo({
    required this.filePath,
  });

  factory MyReelsVideo.fromJson(Map<String, dynamic> json) => MyReelsVideo(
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
