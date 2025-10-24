class ReelsModel {
  final int totalElements;
  final int totalPages;
  final int size;
  final List<ReelContent> content;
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
        content: List<ReelContent>.from(
            json["content"].map((x) => ReelContent.fromJson(x))),
        number: json["number"],
        sort: Sort.fromJson(json["sort"]),
        numberOfElements: json["numberOfElements"],
        pageable: Pageable.fromJson(json["pageable"]),
        first: json["first"],
        last: json["last"],
        empty: json["empty"],
      );
}

class ReelContent {
  final Reel reels;
  final UserReelInteraction userReelInteraction;

  ReelContent({
    required this.reels,
    required this.userReelInteraction,
  });

  factory ReelContent.fromJson(Map<String, dynamic> json) => ReelContent(
        reels: Reel.fromJson(json["reels"]),
        userReelInteraction:
            UserReelInteraction.fromJson(json["userReelInteraction"]),
      );
}

class Reel {
  final int id;
  final int? pujaId;

  final int likeCount;
  final int createdBy;
  final bool following;
  final String description;
  final ReelsVideo reelsVideo;
  final String duration;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String fullName;
  final String profilePicturePath;
  final bool? isAdmin;

  Reel(
      {required this.id,
      required this.createdBy,
      required this.likeCount,
      required this.following,
      required this.description,
      required this.reelsVideo,
      required this.duration,
      required this.createdAt,
      required this.updatedAt,
      required this.fullName,
      required this.profilePicturePath,
      this.isAdmin,
      this.pujaId});

  factory Reel.fromJson(Map<String, dynamic> json) => Reel(
        id: json["id"],
        pujaId: json["pujaId"],
        createdBy: json["createdBy"],
        likeCount: json["likeCount"],
        following: json["following"],
        description: json["description"],
        reelsVideo: ReelsVideo.fromJson(json["reelsVideo"]),
        duration: json["duration"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        fullName: json["fullName"] ?? '',
        profilePicturePath: json["profilePicturePath"] ??
            'https://images.unsplash.com/photo-1511367461989-f85a21fda167',
        isAdmin: json["isAdmin"],
      );
}

class ReelsVideo {
  final String fileName;
  final String fileType;
  final String filePath;
  final int fileSizeInBytes;
  final String etag;

  ReelsVideo({
    required this.fileName,
    required this.fileType,
    required this.filePath,
    required this.fileSizeInBytes,
    required this.etag,
  });

  factory ReelsVideo.fromJson(Map<String, dynamic> json) => ReelsVideo(
        fileName: json["fileName"],
        fileType: json["fileType"],
        filePath: json["filePath"],
        fileSizeInBytes: json["fileSizeInBytes"],
        etag: json["etag"],
      );
}

class UserReelInteraction {
  final int id;
  final int? userId;
  final int shareFrequency;
  final int watchFrequency;
  final int watchDuration;
  final bool liked;
  final bool shared;

  UserReelInteraction({
    required this.id,
    this.userId,
    required this.shareFrequency,
    required this.watchFrequency,
    required this.watchDuration,
    required this.liked,
    required this.shared,
  });

  factory UserReelInteraction.fromJson(Map<String, dynamic> json) =>
      UserReelInteraction(
        id: json["id"] ?? -1,
        userId: json["userId"] ?? 0,
        shareFrequency: json["shareFrequency"],
        watchFrequency: json["watchFrequency"],
        watchDuration: json["watchDuration"],
        liked: json["liked"],
        shared: json["shared"],
      );
}

class Pageable {
  final int offset;
  final Sort sort;
  final bool unpaged;
  final bool paged;
  final int pageNumber;
  final int pageSize;

  Pageable({
    required this.offset,
    required this.sort,
    required this.unpaged,
    required this.paged,
    required this.pageNumber,
    required this.pageSize,
  });

  factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
        offset: json["offset"],
        sort: Sort.fromJson(json["sort"]),
        unpaged: json["unpaged"],
        paged: json["paged"],
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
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
