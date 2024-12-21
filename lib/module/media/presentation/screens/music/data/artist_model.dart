class ArtistModel {
  ArtistModel({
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

  ArtistModel copyWith({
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
    return ArtistModel(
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

  factory ArtistModel.fromJson(Map<String, dynamic> json){
    return ArtistModel(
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
    required this.singerName,
    required this.singerImage,
    required this.languageCode,
    required this.createdAt,
    required this.updatedAt,
    required this.songResponseList,
  });

  final int? id;
  final String? singerName;
  final SingerImage? singerImage;
  final String? languageCode;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<SongResponseList> songResponseList;

  Content copyWith({
    int? id,
    String? singerName,
    SingerImage? singerImage,
    String? languageCode,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<SongResponseList>? songResponseList,
  }) {
    return Content(
      id: id ?? this.id,
      singerName: singerName ?? this.singerName,
      singerImage: singerImage ?? this.singerImage,
      languageCode: languageCode ?? this.languageCode,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      songResponseList: songResponseList ?? this.songResponseList,
    );
  }

  factory Content.fromJson(Map<String, dynamic> json){
    return Content(
      id: json["id"],
      singerName: json["singerName"],
      singerImage: json["singerImage"] == null ? null : SingerImage.fromJson(json["singerImage"]),
      languageCode: json["languageCode"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
      songResponseList: json["songResponseList"] == null ? [] : List<SongResponseList>.from(json["songResponseList"]!.map((x) => SongResponseList.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "singerName": singerName,
    "singerImage": singerImage?.toJson(),
    "languageCode": languageCode,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "songResponseList": songResponseList.map((x) => x?.toJson()).toList(),
  };

}

class SingerImage {
  SingerImage({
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

  SingerImage copyWith({
    String? fileName,
    String? fileType,
    String? filePath,
    num? fileSizeInBytes,
    String? etag,
  }) {
    return SingerImage(
      fileName: fileName ?? this.fileName,
      fileType: fileType ?? this.fileType,
      filePath: filePath ?? this.filePath,
      fileSizeInBytes: fileSizeInBytes ?? this.fileSizeInBytes,
      etag: etag ?? this.etag,
    );
  }

  factory SingerImage.fromJson(Map<String, dynamic> json){
    return SingerImage(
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

class SongResponseList {
  SongResponseList({
    required this.id,
    required this.songName,
    required this.songImage,
    required this.songAudio,
    required this.singerName,
    required this.createdAt,
    required this.updatedAt,
    required this.favourite,
  });

  final int? id;
  final String? songName;
  final SingerImage? songImage;
  final SingerImage? songAudio;
  final dynamic singerName;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool? favourite;

  SongResponseList copyWith({
    int? id,
    String? songName,
    SingerImage? songImage,
    SingerImage? songAudio,
    dynamic? singerName,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? favourite,
  }) {
    return SongResponseList(
      id: id ?? this.id,
      songName: songName ?? this.songName,
      songImage: songImage ?? this.songImage,
      songAudio: songAudio ?? this.songAudio,
      singerName: singerName ?? this.singerName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      favourite: favourite ?? this.favourite,
    );
  }

  factory SongResponseList.fromJson(Map<String, dynamic> json){
    return SongResponseList(
      id: json["id"],
      songName: json["songName"],
      songImage: json["songImage"] == null ? null : SingerImage.fromJson(json["songImage"]),
      songAudio: json["songAudio"] == null ? null : SingerImage.fromJson(json["songAudio"]),
      singerName: json["singerName"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
      favourite: json["favourite"],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "songName": songName,
    "songImage": songImage?.toJson(),
    "songAudio": songAudio?.toJson(),
    "singerName": singerName,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "favourite": favourite,
  };

}

class Pageable {
  Pageable({
    required this.pageNumber,
    required this.pageSize,
    required this.sort,
    required this.offset,
    required this.unpaged,
    required this.paged,
  });

  final num? pageNumber;
  final num? pageSize;
  final Sort? sort;
  final num? offset;
  final bool? unpaged;
  final bool? paged;

  Pageable copyWith({
    num? pageNumber,
    num? pageSize,
    Sort? sort,
    num? offset,
    bool? unpaged,
    bool? paged,
  }) {
    return Pageable(
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
      sort: sort ?? this.sort,
      offset: offset ?? this.offset,
      unpaged: unpaged ?? this.unpaged,
      paged: paged ?? this.paged,
    );
  }

  factory Pageable.fromJson(Map<String, dynamic> json){
    return Pageable(
      pageNumber: json["pageNumber"],
      pageSize: json["pageSize"],
      sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
      offset: json["offset"],
      unpaged: json["unpaged"],
      paged: json["paged"],
    );
  }

  Map<String, dynamic> toJson() => {
    "pageNumber": pageNumber,
    "pageSize": pageSize,
    "sort": sort?.toJson(),
    "offset": offset,
    "unpaged": unpaged,
    "paged": paged,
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
