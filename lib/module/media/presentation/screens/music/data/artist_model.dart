// // To parse this JSON data, do
// //
// //     final artistMode = artistModeFromJson(jsonString);
//
// import 'dart:convert';
//
// import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';
//
// ArtistMode artistModeFromJson(String str) =>
//     ArtistMode.fromJson(json.decode(str));
//
// String artistModeToJson(ArtistMode data) => json.encode(data.toJson());
//
// class ArtistMode {
//   List<ArtistData>? content;
//   Pageable? pageable;
//   int? totalElements;
//   int? totalPages;
//   bool? last;
//   int? size;
//   int? number;
//   Sort? sort;
//   int? numberOfElements;
//   bool? first;
//   bool? empty;
//
//   ArtistMode({
//     this.content,
//     this.pageable,
//     this.totalElements,
//     this.totalPages,
//     this.last,
//     this.size,
//     this.number,
//     this.sort,
//     this.numberOfElements,
//     this.first,
//     this.empty,
//   });
//
//   factory ArtistMode.fromJson(Map<String, dynamic> json) => ArtistMode(
//     content: json["content"] == null
//         ? []
//         : List<ArtistData>.from(
//         json["content"]!.map((x) => ArtistData.fromJson(x))),
//     pageable: json["pageable"] == null
//         ? null
//         : Pageable.fromJson(json["pageable"]),
//     totalElements: json["totalElements"],
//     totalPages: json["totalPages"],
//     last: json["last"],
//     size: json["size"],
//     number: json["number"],
//     sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
//     numberOfElements: json["numberOfElements"],
//     first: json["first"],
//     empty: json["empty"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "content": content == null
//         ? []
//         : List<dynamic>.from(content!.map((x) => x.toJson())),
//     "pageable": pageable?.toJson(),
//     "totalElements": totalElements,
//     "totalPages": totalPages,
//     "last": last,
//     "size": size,
//     "number": number,
//     "sort": sort?.toJson(),
//     "numberOfElements": numberOfElements,
//     "first": first,
//     "empty": empty,
//   };
// }
//
// class ArtistData {
//   int? id;
//   String? singerName;
//   SingerImage? singerImage;
//   String? languageCode;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   List<SongResponseList>? songResponseList;
//
//   ArtistData({
//     this.id,
//     this.singerName,
//     this.singerImage,
//     this.languageCode,
//     this.createdAt,
//     this.updatedAt,
//     this.songResponseList,
//   });
//
//   factory ArtistData.fromJson(Map<String, dynamic> json) => ArtistData(
//     id: json["id"],
//     singerName: json["singerName"],
//     singerImage: json["singerImage"] == null
//         ? null
//         : SingerImage.fromJson(json["singerImage"]),
//     languageCode: json["languageCode"],
//     createdAt: json["createdAt"] == null
//         ? null
//         : DateTime.parse(json["createdAt"]),
//     updatedAt: json["updatedAt"] == null
//         ? null
//         : DateTime.parse(json["updatedAt"]),
//     songResponseList: json["songResponseList"] == null
//         ? []
//         : List<SongResponseList>.from(json["songResponseList"]!
//         .map((x) => SongResponseList.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "singerName": singerName,
//     "singerImage": singerImage?.toJson(),
//     "languageCode": languageCode,
//     "createdAt": createdAt?.toIso8601String(),
//     "updatedAt": updatedAt?.toIso8601String(),
//     "songResponseList": songResponseList == null
//         ? []
//         : List<dynamic>.from(songResponseList!.map((x) => x.toJson())),
//   };
// }
//
// class SingerImage {
//   String? fileName;
//   FileType? fileType;
//   String? filePath;
//   int? fileSizeInBytes;
//   String? etag;
//
//   SingerImage({
//     this.fileName,
//     this.fileType,
//     this.filePath,
//     this.fileSizeInBytes,
//     this.etag,
//   });
//
//   factory SingerImage.fromJson(Map<String, dynamic> json) => SingerImage(
//     fileName: json["fileName"],
//     fileType: fileTypeValues.map[json["fileType"]]!,
//     filePath: json["filePath"],
//     fileSizeInBytes: json["fileSizeInBytes"],
//     etag: json["etag"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "fileName": fileName,
//     "fileType": fileTypeValues.reverse[fileType],
//     "filePath": filePath,
//     "fileSizeInBytes": fileSizeInBytes,
//     "etag": etag,
//   };
// }
//
// enum FileType { AUDIO_MPEG, IMAGE_JPEG }
//
// final fileTypeValues = EnumValues(
//     {"audio/mpeg": FileType.AUDIO_MPEG, "image/jpeg": FileType.IMAGE_JPEG});
//
// // class SongResponseList {
// //   int? id;
// //   String? songName;
// //   SingerImage? songImage;
// //   SingerImage? songAudio;
// //   dynamic singerName;
// //   DateTime? createdAt;
// //   DateTime? updatedAt;
// //   bool? favourite;
// //
// //   SongResponseList({
// //     this.id,
// //     this.songName,
// //     this.songImage,
// //     this.songAudio,
// //     this.singerName,
// //     this.createdAt,
// //     this.updatedAt,
// //     this.favourite,
// //   });
// //
// //   factory SongResponseList.fromJson(Map<String, dynamic> json) => SongResponseList(
// //     id: json["id"],
// //     songName: json["songName"],
// //     songImage: json["songImage"] == null ? null : SingerImage.fromJson(json["songImage"]),
// //     songAudio: json["songAudio"] == null ? null : SingerImage.fromJson(json["songAudio"]),
// //     singerName: json["singerName"],
// //     createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
// //     updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
// //     favourite: json["favourite"],
// //   );
// //
// //   Map<String, dynamic> toJson() => {
// //     "id": id,
// //     "songName": songName,
// //     "songImage": songImage?.toJson(),
// //     "songAudio": songAudio?.toJson(),
// //     "singerName": singerName,
// //     "createdAt": createdAt?.toIso8601String(),
// //     "updatedAt": updatedAt?.toIso8601String(),
// //     "favourite": favourite,
// //   };
// // }
//
// class Pageable {
//   int? pageNumber;
//   int? pageSize;
//   Sort? sort;
//   int? offset;
//   bool? unpaged;
//   bool? paged;
//
//   Pageable({
//     this.pageNumber,
//     this.pageSize,
//     this.sort,
//     this.offset,
//     this.unpaged,
//     this.paged,
//   });
//
//   factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
//     pageNumber: json["pageNumber"],
//     pageSize: json["pageSize"],
//     sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
//     offset: json["offset"],
//     unpaged: json["unpaged"],
//     paged: json["paged"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "pageNumber": pageNumber,
//     "pageSize": pageSize,
//     "sort": sort?.toJson(),
//     "offset": offset,
//     "unpaged": unpaged,
//     "paged": paged,
//   };
// }
//
// class Sort {
//   bool? empty;
//   bool? sorted;
//   bool? unsorted;
//
//   Sort({
//     this.empty,
//     this.sorted,
//     this.unsorted,
//   });
//
//   factory Sort.fromJson(Map<String, dynamic> json) => Sort(
//     empty: json["empty"],
//     sorted: json["sorted"],
//     unsorted: json["unsorted"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "empty": empty,
//     "sorted": sorted,
//     "unsorted": unsorted,
//   };
// }
//
// class EnumValues<T> {
//   Map<String, T> map;
//   late Map<T, String> reverseMap;
//
//   EnumValues(this.map);
//
//   Map<T, String> get reverse {
//     reverseMap = map.map((k, v) => MapEntry(v, k));
//     return reverseMap;
//   }
// }


// To parse this JSON data, do
//
//     final artistMode = artistModeFromJson(jsonString);

import 'dart:convert';

import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';

ArtistMode artistModeFromJson(String str) => ArtistMode.fromJson(json.decode(str));

String artistModeToJson(ArtistMode data) => json.encode(data.toJson());

class ArtistMode {
  List<Content>? content;
  Pageable? pageable;
  int? totalElements;
  int? totalPages;
  bool? last;
  int? size;
  int? number;
  Sort? sort;
  int? numberOfElements;
  bool? first;
  bool? empty;

  ArtistMode({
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

  factory ArtistMode.fromJson(Map<String, dynamic> json) => ArtistMode(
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

  Map<String, dynamic> toJson() => {
    "content": content == null ? [] : List<dynamic>.from(content!.map((x) => x.toJson())),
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
  int? id;
  String? singerName;
  SingerImage? singerImage;
  String? languageCode;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<SongResponseList>? songResponseList;

  Content({
    this.id,
    this.singerName,
    this.singerImage,
    this.languageCode,
    this.createdAt,
    this.updatedAt,
    this.songResponseList,
  });

  factory Content.fromJson(Map<String, dynamic> json) => Content(
    id: json["id"],
    singerName: json["singerName"],
    singerImage: json["singerImage"] == null ? null : SingerImage.fromJson(json["singerImage"]),
    languageCode: json["languageCode"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    songResponseList: json["songResponseList"] == null ? [] : List<SongResponseList>.from(json["songResponseList"]!.map((x) => SongResponseList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "singerName": singerName,
    "singerImage": singerImage?.toJson(),
    "languageCode": languageCode,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "songResponseList": songResponseList == null ? [] : List<dynamic>.from(songResponseList!.map((x) => x.toJson())),
  };
}

class SingerImage {
  String? fileName;
  FileType? fileType;
  String? filePath;
  int? fileSizeInBytes;
  String? etag;

  SingerImage({
    this.fileName,
    this.fileType,
    this.filePath,
    this.fileSizeInBytes,
    this.etag,
  });

  factory SingerImage.fromJson(Map<String, dynamic> json) => SingerImage(
    fileName: json["fileName"],
    fileType: fileTypeValues.map[json["fileType"]]!,
    filePath: json["filePath"],
    fileSizeInBytes: json["fileSizeInBytes"],
    etag: json["etag"],
  );

  Map<String, dynamic> toJson() => {
    "fileName": fileName,
    "fileType": fileTypeValues.reverse[fileType],
    "filePath": filePath,
    "fileSizeInBytes": fileSizeInBytes,
    "etag": etag,
  };
}

enum FileType {
  AUDIO_MPEG,
  IMAGE_JPEG
}

final fileTypeValues = EnumValues({
  "audio/mpeg": FileType.AUDIO_MPEG,
  "image/jpeg": FileType.IMAGE_JPEG
});



class Pageable {
  int? pageNumber;
  int? pageSize;
  Sort? sort;
  int? offset;
  bool? unpaged;
  bool? paged;

  Pageable({
    this.pageNumber,
    this.pageSize,
    this.sort,
    this.offset,
    this.unpaged,
    this.paged,
  });

  factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
    pageNumber: json["pageNumber"],
    pageSize: json["pageSize"],
    sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
    offset: json["offset"],
    unpaged: json["unpaged"],
    paged: json["paged"],
  );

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

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
