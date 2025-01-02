class CommunityTempleModel {
  CommunityTempleModel({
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

  CommunityTempleModel copyWith({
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
    return CommunityTempleModel(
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

  factory CommunityTempleModel.fromJson(Map<String, dynamic> json){
    return CommunityTempleModel(
      content: json["content"] == null ? [] : List<Content>.from(json["content"]!.map((x) => Content.fromJson(x))),
      pageable: json["pageable"] == null ? null : Pageable.fromJson(json["pageable"]),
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
    required this.templeName,
    required this.templeHistory,
    required this.mythology,
    required this.templeThumbnail,
    required this.deityPhoto,
    required this.interiorPhoto,
    required this.exteriorPhoto,
    required this.eventsPhoto,
    required this.followerCount,
    required this.createdAt,
    required this.updatedAt,
    required this.join,
  });

  final int? id;
  final String? templeName;
  final String? templeHistory;
  final String? mythology;
  final TempleThumbnail? templeThumbnail;
  final List<TempleThumbnail> deityPhoto;
  final List<TempleThumbnail> interiorPhoto;
  final List<TempleThumbnail> exteriorPhoto;
  final List<TempleThumbnail> eventsPhoto;
  final num? followerCount;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool? join;

  Content copyWith({
    int? id,
    String? templeName,
    String? templeHistory,
    String? mythology,
    TempleThumbnail? templeThumbnail,
    List<TempleThumbnail>? deityPhoto,
    List<TempleThumbnail>? interiorPhoto,
    List<TempleThumbnail>? exteriorPhoto,
    List<TempleThumbnail>? eventsPhoto,
    num? followerCount,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? join,
  }) {
    return Content(
      id: id ?? this.id,
      templeName: templeName ?? this.templeName,
      templeHistory: templeHistory ?? this.templeHistory,
      mythology: mythology ?? this.mythology,
      templeThumbnail: templeThumbnail ?? this.templeThumbnail,
      deityPhoto: deityPhoto ?? this.deityPhoto,
      interiorPhoto: interiorPhoto ?? this.interiorPhoto,
      exteriorPhoto: exteriorPhoto ?? this.exteriorPhoto,
      eventsPhoto: eventsPhoto ?? this.eventsPhoto,
      followerCount: followerCount ?? this.followerCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      join: join ?? this.join,
    );
  }

  factory Content.fromJson(Map<String, dynamic> json){
    return Content(
      id: json["id"],
      templeName: json["templeName"],
      templeHistory: json["templeHistory"],
      mythology: json["mythology"],
      templeThumbnail: json["templeThumbnail"] == null ? null : TempleThumbnail.fromJson(json["templeThumbnail"]),
      deityPhoto: json["deityPhoto"] == null ? [] : List<TempleThumbnail>.from(json["deityPhoto"]!.map((x) => TempleThumbnail.fromJson(x))),
      interiorPhoto: json["interiorPhoto"] == null ? [] : List<TempleThumbnail>.from(json["interiorPhoto"]!.map((x) => TempleThumbnail.fromJson(x))),
      exteriorPhoto: json["exteriorPhoto"] == null ? [] : List<TempleThumbnail>.from(json["exteriorPhoto"]!.map((x) => TempleThumbnail.fromJson(x))),
      eventsPhoto: json["eventsPhoto"] == null ? [] : List<TempleThumbnail>.from(json["eventsPhoto"]!.map((x) => TempleThumbnail.fromJson(x))),
      followerCount: json["followerCount"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
      join: json["join"],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "templeName": templeName,
    "templeHistory": templeHistory,
    "mythology": mythology,
    "templeThumbnail": templeThumbnail?.toJson(),
    "deityPhoto": deityPhoto.map((x) => x?.toJson()).toList(),
    "interiorPhoto": interiorPhoto.map((x) => x?.toJson()).toList(),
    "exteriorPhoto": exteriorPhoto.map((x) => x?.toJson()).toList(),
    "eventsPhoto": eventsPhoto.map((x) => x?.toJson()).toList(),
    "followerCount": followerCount,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "join": join,
  };

}

class TempleThumbnail {
  TempleThumbnail({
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

  TempleThumbnail copyWith({
    String? fileName,
    String? fileType,
    String? filePath,
    num? fileSizeInBytes,
    String? etag,
  }) {
    return TempleThumbnail(
      fileName: fileName ?? this.fileName,
      fileType: fileType ?? this.fileType,
      filePath: filePath ?? this.filePath,
      fileSizeInBytes: fileSizeInBytes ?? this.fileSizeInBytes,
      etag: etag ?? this.etag,
    );
  }

  factory TempleThumbnail.fromJson(Map<String, dynamic> json){
    return TempleThumbnail(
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

  factory Pageable.fromJson(Map<String, dynamic> json){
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

  factory Sort.fromJson(Map<String, dynamic> json){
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
