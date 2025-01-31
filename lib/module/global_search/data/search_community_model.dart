class SearchCommunityModel {
  SearchCommunityModel({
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

  final num? totalElements;
  final num? totalPages;
  final num? size;
  final List<CommunityPost> content;
  final num? number;
  final Sort? sort;
  final num? numberOfElements;
  final Pageable? pageable;
  final bool? first;
  final bool? last;
  final bool? empty;

  SearchCommunityModel copyWith({
    num? totalElements,
    num? totalPages,
    num? size,
    List<CommunityPost>? content,
    num? number,
    Sort? sort,
    num? numberOfElements,
    Pageable? pageable,
    bool? first,
    bool? last,
    bool? empty,
  }) {
    return SearchCommunityModel(
      totalElements: totalElements ?? this.totalElements,
      totalPages: totalPages ?? this.totalPages,
      size: size ?? this.size,
      content: content ?? this.content,
      number: number ?? this.number,
      sort: sort ?? this.sort,
      numberOfElements: numberOfElements ?? this.numberOfElements,
      pageable: pageable ?? this.pageable,
      first: first ?? this.first,
      last: last ?? this.last,
      empty: empty ?? this.empty,
    );
  }

  factory SearchCommunityModel.fromJson(Map<String, dynamic> json) {
    return SearchCommunityModel(
      totalElements: json["totalElements"],
      totalPages: json["totalPages"],
      size: json["size"],
      content: json["content"] == null
          ? []
          : List<CommunityPost>.from(
              json["content"]!.map((x) => CommunityPost.fromJson(x))),
      number: json["number"],
      sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
      numberOfElements: json["numberOfElements"],
      pageable:
          json["pageable"] == null ? null : Pageable.fromJson(json["pageable"]),
      first: json["first"],
      last: json["last"],
      empty: json["empty"],
    );
  }

  Map<String, dynamic> toJson() => {
        "totalElements": totalElements,
        "totalPages": totalPages,
        "size": size,
        "content": content.map((x) => x?.toJson()).toList(),
        "number": number,
        "sort": sort?.toJson(),
        "numberOfElements": numberOfElements,
        "pageable": pageable?.toJson(),
        "first": first,
        "last": last,
        "empty": empty,
      };
}

class CommunityPost {
  CommunityPost({
    required this.id,
    required this.eventName,
    required this.eventDate,
    required this.eventDescription,
    required this.thumbnailPhoto,
    required this.createdAt,
    required this.updatedAt,
    required this.likeCount,
    required this.like,
  });

  final int? id;
  final String? eventName;
  final DateTime? eventDate;
  final String? eventDescription;
  final ThumbnailPhoto? thumbnailPhoto;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final num? likeCount;
  final bool? like;

  CommunityPost copyWith({
    int? id,
    String? eventName,
    DateTime? eventDate,
    String? eventDescription,
    ThumbnailPhoto? thumbnailPhoto,
    DateTime? createdAt,
    DateTime? updatedAt,
    num? likeCount,
    bool? like,
  }) {
    return CommunityPost(
      id: id ?? this.id,
      eventName: eventName ?? this.eventName,
      eventDate: eventDate ?? this.eventDate,
      eventDescription: eventDescription ?? this.eventDescription,
      thumbnailPhoto: thumbnailPhoto ?? this.thumbnailPhoto,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      likeCount: likeCount ?? this.likeCount,
      like: like ?? this.like,
    );
  }

  factory CommunityPost.fromJson(Map<String, dynamic> json) {
    return CommunityPost(
      id: json["id"],
      eventName: json["eventName"],
      eventDate: DateTime.tryParse(json["eventDate"] ?? ""),
      eventDescription: json["eventDescription"],
      thumbnailPhoto: json["thumbnailPhoto"] == null
          ? null
          : ThumbnailPhoto.fromJson(json["thumbnailPhoto"]),
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
      likeCount: json["likeCount"],
      like: json["like"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "eventName": eventName,
        "eventDate":
            "${eventDate?.year.toString().padLeft(4, '0')}-${eventDate?.month.toString().padLeft(2, '0')}-${eventDate?.day.toString().padLeft(2, '0')}",
        "eventDescription": eventDescription,
        "thumbnailPhoto": thumbnailPhoto?.toJson(),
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
    required this.offset,
    required this.sort,
    required this.paged,
    required this.pageNumber,
    required this.pageSize,
    required this.unpaged,
  });

  final num? offset;
  final Sort? sort;
  final bool? paged;
  final num? pageNumber;
  final num? pageSize;
  final bool? unpaged;

  Pageable copyWith({
    num? offset,
    Sort? sort,
    bool? paged,
    num? pageNumber,
    num? pageSize,
    bool? unpaged,
  }) {
    return Pageable(
      offset: offset ?? this.offset,
      sort: sort ?? this.sort,
      paged: paged ?? this.paged,
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
      unpaged: unpaged ?? this.unpaged,
    );
  }

  factory Pageable.fromJson(Map<String, dynamic> json) {
    return Pageable(
      offset: json["offset"],
      sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
      paged: json["paged"],
      pageNumber: json["pageNumber"],
      pageSize: json["pageSize"],
      unpaged: json["unpaged"],
    );
  }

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
