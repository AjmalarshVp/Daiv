// To parse this JSON data, do
//
//     final otherProfileReelsModel = otherProfileReelsModelFromJson(jsonString);

import 'dart:convert';

OtherProfileReelsModel otherProfileReelsModelFromJson(String str) => OtherProfileReelsModel.fromJson(json.decode(str));

String otherProfileReelsModelToJson(OtherProfileReelsModel data) => json.encode(data.toJson());

class OtherProfileReelsModel {
  int? totalElements;
  int? totalPages;
  int? size;
  List<Content>? content;
  int? number;
  Sort? sort;
  int? numberOfElements;
  Pageable? pageable;
  bool? first;
  bool? last;
  bool? empty;

  OtherProfileReelsModel({
    this.totalElements,
    this.totalPages,
    this.size,
    this.content,
    this.number,
    this.sort,
    this.numberOfElements,
    this.pageable,
    this.first,
    this.last,
    this.empty,
  });

  factory OtherProfileReelsModel.fromJson(Map<String, dynamic> json) => OtherProfileReelsModel(
    totalElements: json["totalElements"],
    totalPages: json["totalPages"],
    size: json["size"],
    content: json["content"] == null ? [] : List<Content>.from(json["content"]!.map((x) => Content.fromJson(x))),
    number: json["number"],
    sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
    numberOfElements: json["numberOfElements"],
    pageable: json["pageable"] == null ? null : Pageable.fromJson(json["pageable"]),
    first: json["first"],
    last: json["last"],
    empty: json["empty"],
  );

  Map<String, dynamic> toJson() => {
    "totalElements": totalElements,
    "totalPages": totalPages,
    "size": size,
    "content": content == null ? [] : List<dynamic>.from(content!.map((x) => x.toJson())),
    "number": number,
    "sort": sort?.toJson(),
    "numberOfElements": numberOfElements,
    "pageable": pageable?.toJson(),
    "first": first,
    "last": last,
    "empty": empty,
  };
}

class Content {
  int? id;
  String? description;
  ReelsVideo? reelsVideo;
  String? duration;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? createdBy;
  String? fullName;
  String? profilePicturePath;
  int? shareCount;
  int? likeCount;
  bool? following;
  bool? liked;

  Content({
    this.id,
    this.description,
    this.reelsVideo,
    this.duration,
    this.createdAt,
    this.updatedAt,
    this.createdBy,
    this.fullName,
    this.profilePicturePath,
    this.shareCount,
    this.likeCount,
    this.following,
    this.liked,
  });

  factory Content.fromJson(Map<String, dynamic> json) => Content(
    id: json["id"],
    description: json["description"],
    reelsVideo: json["reelsVideo"] == null ? null : ReelsVideo.fromJson(json["reelsVideo"]),
    duration: json["duration"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    createdBy: json["createdBy"],
    fullName: json["fullName"],
    profilePicturePath: json["profilePicturePath"],
    shareCount: json["shareCount"],
    likeCount: json["likeCount"],
    following: json["following"],
    liked: json["liked"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "description": description,
    "reelsVideo": reelsVideo?.toJson(),
    "duration": duration,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "createdBy": createdBy,
    "fullName": fullName,
    "profilePicturePath": profilePicturePath,
    "shareCount": shareCount,
    "likeCount": likeCount,
    "following": following,
    "liked": liked,
  };
}

class ReelsVideo {
  String? fileName;
  String? fileType;
  String? filePath;
  int? fileSizeInBytes;
  String? etag;

  ReelsVideo({
    this.fileName,
    this.fileType,
    this.filePath,
    this.fileSizeInBytes,
    this.etag,
  });

  factory ReelsVideo.fromJson(Map<String, dynamic> json) => ReelsVideo(
    fileName: json["fileName"],
    fileType: json["fileType"],
    filePath: json["filePath"],
    fileSizeInBytes: json["fileSizeInBytes"],
    etag: json["etag"],
  );

  Map<String, dynamic> toJson() => {
    "fileName": fileName,
    "fileType": fileType,
    "filePath": filePath,
    "fileSizeInBytes": fileSizeInBytes,
    "etag": etag,
  };
}

class Pageable {
  int? offset;
  Sort? sort;
  bool? paged;
  int? pageNumber;
  int? pageSize;
  bool? unpaged;

  Pageable({
    this.offset,
    this.sort,
    this.paged,
    this.pageNumber,
    this.pageSize,
    this.unpaged,
  });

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
  bool? empty;
  bool? sorted;
  bool? unsorted;

  Sort({
    this.empty,
    this.sorted,
    this.unsorted,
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
