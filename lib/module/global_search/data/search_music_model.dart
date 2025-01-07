import 'dart:convert';

class MusicSearchModel {
  final List<SearchMusicModel>? content;
  final Pageable? pageable;
  final int? totalElements;
  final int? totalPages;
  final bool? last;
  final int? size;
  final int? number;
  final Sort? sort;
  final int? numberOfElements;
  final bool? first;
  final bool? empty;

  MusicSearchModel({
    this.content,
    this.pageable,
    this.totalElements,
    this.totalPages,
    this.last,
    this.size,
    this.number,
    this.sort,
    this.numberOfElements,
    this.first,
    this.empty,
  });

  factory MusicSearchModel.fromRawJson(String str) =>
      MusicSearchModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MusicSearchModel.fromJson(Map<String, dynamic> json) =>
      MusicSearchModel(
        content: json["content"] == null
            ? []
            : List<SearchMusicModel>.from(
                json["content"]!.map((x) => SearchMusicModel.fromJson(x))),
        pageable: json["pageable"] == null
            ? null
            : Pageable.fromJson(json["pageable"]),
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

  Map<String, dynamic> toJson() => {
        "content": content == null
            ? []
            : List<dynamic>.from(content!.map((x) => x.toJson())),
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

class SearchMusicModel {
  final int? id;
  final String? songName;
  final Song? songImage;
  final Song? songAudio;
  final dynamic singerName;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool? favourite;

  SearchMusicModel({
    this.id,
    this.songName,
    this.songImage,
    this.songAudio,
    this.singerName,
    this.createdAt,
    this.updatedAt,
    this.favourite,
  });

  factory SearchMusicModel.fromRawJson(String str) =>
      SearchMusicModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SearchMusicModel.fromJson(Map<String, dynamic> json) =>
      SearchMusicModel(
        id: json["id"],
        songName: json["songName"],
        songImage:
            json["songImage"] == null ? null : Song.fromJson(json["songImage"]),
        songAudio:
            json["songAudio"] == null ? null : Song.fromJson(json["songAudio"]),
        singerName: json["singerName"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        favourite: json["favourite"],
      );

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

class Song {
  final String? fileName;
  final FileType? fileType;
  final String? filePath;
  final int? fileSizeInBytes;
  final Etag? etag;

  Song({
    this.fileName,
    this.fileType,
    this.filePath,
    this.fileSizeInBytes,
    this.etag,
  });

  factory Song.fromRawJson(String str) => Song.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Song.fromJson(Map<String, dynamic> json) => Song(
        fileName: json["fileName"],
        fileType: fileTypeValues.map[json["fileType"]]!,
        filePath: json["filePath"],
        fileSizeInBytes: json["fileSizeInBytes"],
        etag: etagValues.map[json["etag"]]!,
      );

  Map<String, dynamic> toJson() => {
        "fileName": fileName,
        "fileType": fileTypeValues.reverse[fileType],
        "filePath": filePath,
        "fileSizeInBytes": fileSizeInBytes,
        "etag": etagValues.reverse[etag],
      };
}

enum Etag {
  F9_EBC241_EC199062_FA53_A3449_E376_D13,
  THE_992_F7_C06_BF73_D5416_D93_EB4_A2_E476887_2
}

final etagValues = EnumValues({
  "f9ebc241ec199062fa53a3449e376d13":
      Etag.F9_EBC241_EC199062_FA53_A3449_E376_D13,
  "992f7c06bf73d5416d93eb4a2e476887-2":
      Etag.THE_992_F7_C06_BF73_D5416_D93_EB4_A2_E476887_2
});

enum FileType { AUDIO_MPEG, IMAGE_JPEG }

final fileTypeValues = EnumValues(
    {"audio/mpeg": FileType.AUDIO_MPEG, "image/jpeg": FileType.IMAGE_JPEG});

class Pageable {
  final int? pageNumber;
  final int? pageSize;
  final Sort? sort;
  final int? offset;
  final bool? paged;
  final bool? unpaged;

  Pageable({
    this.pageNumber,
    this.pageSize,
    this.sort,
    this.offset,
    this.paged,
    this.unpaged,
  });

  factory Pageable.fromRawJson(String str) =>
      Pageable.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
        offset: json["offset"],
        paged: json["paged"],
        unpaged: json["unpaged"],
      );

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
  final bool? empty;
  final bool? sorted;
  final bool? unsorted;

  Sort({
    this.empty,
    this.sorted,
    this.unsorted,
  });

  factory Sort.fromRawJson(String str) => Sort.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
