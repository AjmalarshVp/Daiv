class CommunityPostsModel {
  CommunityPostsModel({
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

  final List<Content> content;
  final Pageable? pageable;
  final num? totalElements;
  final num? totalPages;
  final bool? last;
  final num? size;
  final num? number;
  final Sort? sort;
  final num? numberOfElements;
  final bool? first;
  final bool? empty;

  CommunityPostsModel copyWith({
    List<Content>? content,
    Pageable? pageable,
    num? totalElements,
    num? totalPages,
    bool? last,
    num? size,
    num? number,
    Sort? sort,
    num? numberOfElements,
    bool? first,
    bool? empty,
  }) {
    return CommunityPostsModel(
      content: content ?? this.content,
      pageable: pageable ?? this.pageable,
      totalElements: totalElements ?? this.totalElements,
      totalPages: totalPages ?? this.totalPages,
      last: last ?? this.last,
      size: size ?? this.size,
      number: number ?? this.number,
      sort: sort ?? this.sort,
      numberOfElements: numberOfElements ?? this.numberOfElements,
      first: first ?? this.first,
      empty: empty ?? this.empty,
    );
  }

  factory CommunityPostsModel.fromJson(Map<String, dynamic> json) {
    return CommunityPostsModel(
      content: json["content"] == null
          ? []
          : List<Content>.from(
              json["content"]!.map((x) => Content.fromJson(x))),
      pageable:
          json["pageable"] == null ? null : Pageable.fromJson(json["pageable"]),
      totalElements: json["totalElements"],
      totalPages: json["totalPages"],
      last: json["last"],
      size: json["size"],
      number: json["number"],
      sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
      numberOfElements: json["numberOfElements"],
      first: json["first"],
      empty: json["empty"],
    );
  }

  Map<String, dynamic> toJson() => {
        "content": content.map((x) => x?.toJson()).toList(),
        "pageable": pageable?.toJson(),
        "totalElements": totalElements,
        "totalPages": totalPages,
        "last": last,
        "size": size,
        "number": number,
        "sort": sort?.toJson(),
        "numberOfElements": numberOfElements,
        "first": first,
        "empty": empty,
      };
}

class Content {
  Content({
    required this.id,
    required this.templeId,
    required this.eventName,
    required this.eventDate,
    required this.eventDescription,
    required this.thumbnailPhoto,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.likeCount,
    required this.like,
  });

  final int? id;
  final num? templeId;
  final String? eventName;
  final DateTime? eventDate;
  final String? eventDescription;
  final ThumbnailPhoto? thumbnailPhoto;
  final num? createdBy;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final num? likeCount;
  final bool? like;

  Content copyWith({
    int? id,
    num? templeId,
    String? eventName,
    DateTime? eventDate,
    String? eventDescription,
    ThumbnailPhoto? thumbnailPhoto,
    num? createdBy,
    DateTime? createdAt,
    DateTime? updatedAt,
    num? likeCount,
    bool? like,
  }) {
    return Content(
      id: id ?? this.id,
      templeId: templeId ?? this.templeId,
      eventName: eventName ?? this.eventName,
      eventDate: eventDate ?? this.eventDate,
      eventDescription: eventDescription ?? this.eventDescription,
      thumbnailPhoto: thumbnailPhoto ?? this.thumbnailPhoto,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      likeCount: likeCount ?? this.likeCount,
      like: like ?? this.like,
    );
  }

  factory Content.fromJson(Map<String, dynamic> json) {
    return Content(
      id: json["id"],
      templeId: json["templeId"],
      eventName: json["eventName"],
      eventDate: DateTime.tryParse(json["eventDate"] ?? ""),
      eventDescription: json["eventDescription"],
      thumbnailPhoto: json["thumbnailPhoto"] == null
          ? null
          : ThumbnailPhoto.fromJson(json["thumbnailPhoto"]),
      createdBy: json["createdBy"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
      likeCount: json["likeCount"],
      like: json["like"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "templeId": templeId,
        "eventName": eventName,
        "eventDate":
            "${eventDate?.year.toString().padLeft(4, '0')}-${eventDate?.month.toString().padLeft(2, '0')}-${eventDate?.day.toString().padLeft(2, '0')}",
        "eventDescription": eventDescription,
        "thumbnailPhoto": thumbnailPhoto?.toJson(),
        "createdBy": createdBy,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "likeCount": likeCount,
        "like": like,
      };
}

class ThumbnailPhoto {
  ThumbnailPhoto({
    required this.fileName,
    required this.fileType,
    required this.filePath,
    required this.fileSizeInBytes,
    required this.etag,
  });

  final String? fileName;
  final String? fileType;
  final String? filePath;
  final num? fileSizeInBytes;
  final String? etag;

  ThumbnailPhoto copyWith({
    String? fileName,
    String? fileType,
    String? filePath,
    num? fileSizeInBytes,
    String? etag,
  }) {
    return ThumbnailPhoto(
      fileName: fileName ?? this.fileName,
      fileType: fileType ?? this.fileType,
      filePath: filePath ?? this.filePath,
      fileSizeInBytes: fileSizeInBytes ?? this.fileSizeInBytes,
      etag: etag ?? this.etag,
    );
  }

  factory ThumbnailPhoto.fromJson(Map<String, dynamic> json) {
    return ThumbnailPhoto(
      fileName: json["fileName"],
      fileType: json["fileType"],
      filePath: json["filePath"],
      fileSizeInBytes: json["fileSizeInBytes"],
      etag: json["etag"],
    );
  }

  Map<String, dynamic> toJson() => {
        "fileName": fileName,
        "fileType": fileType,
        "filePath": filePath,
        "fileSizeInBytes": fileSizeInBytes,
        "etag": etag,
      };
}

class Pageable {
  Pageable({
    required this.pageNumber,
    required this.pageSize,
    required this.sort,
    required this.offset,
    required this.paged,
    required this.unpaged,
  });

  final num? pageNumber;
  final num? pageSize;
  final Sort? sort;
  final num? offset;
  final bool? paged;
  final bool? unpaged;

  Pageable copyWith({
    num? pageNumber,
    num? pageSize,
    Sort? sort,
    num? offset,
    bool? paged,
    bool? unpaged,
  }) {
    return Pageable(
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
      sort: sort ?? this.sort,
      offset: offset ?? this.offset,
      paged: paged ?? this.paged,
      unpaged: unpaged ?? this.unpaged,
    );
  }

  factory Pageable.fromJson(Map<String, dynamic> json) {
    return Pageable(
      pageNumber: json["pageNumber"],
      pageSize: json["pageSize"],
      sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
      offset: json["offset"],
      paged: json["paged"],
      unpaged: json["unpaged"],
    );
  }

  Map<String, dynamic> toJson() => {
        "pageNumber": pageNumber,
        "pageSize": pageSize,
        "sort": sort?.toJson(),
        "offset": offset,
        "paged": paged,
        "unpaged": unpaged,
      };
}

class Sort {
  Sort({
    required this.empty,
    required this.sorted,
    required this.unsorted,
  });

  final bool? empty;
  final bool? sorted;
  final bool? unsorted;

  Sort copyWith({
    bool? empty,
    bool? sorted,
    bool? unsorted,
  }) {
    return Sort(
      empty: empty ?? this.empty,
      sorted: sorted ?? this.sorted,
      unsorted: unsorted ?? this.unsorted,
    );
  }

  factory Sort.fromJson(Map<String, dynamic> json) {
    return Sort(
      empty: json["empty"],
      sorted: json["sorted"],
      unsorted: json["unsorted"],
    );
  }

  Map<String, dynamic> toJson() => {
        "empty": empty,
        "sorted": sorted,
        "unsorted": unsorted,
      };
}
