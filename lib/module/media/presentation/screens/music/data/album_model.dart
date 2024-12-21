// To parse this JSON data, do
//
//     final albumModel = albumModelFromJson(jsonString);

import 'dart:convert';

import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';

AlbumModel albumModelFromJson(String str) =>
    AlbumModel.fromJson(json.decode(str));

String albumModelToJson(AlbumModel data) => json.encode(data.toJson());

class AlbumModel {
  List<AlbumData>? content;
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

  AlbumModel({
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

  factory AlbumModel.fromJson(Map<String, dynamic> json) => AlbumModel(
        content: json["content"] == null
            ? []
            : List<AlbumData>.from(
                json["content"]!.map((x) => AlbumData.fromJson(x))),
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

class AlbumData {
  int? id;
  String? albumName;
  AlbumImage? albumImage;
  String? languageCode;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<SongResponseList>? songResponseList;

  AlbumData({
    this.id,
    this.albumName,
    this.albumImage,
    this.languageCode,
    this.createdAt,
    this.updatedAt,
    this.songResponseList,
  });

  factory AlbumData.fromJson(Map<String, dynamic> json) => AlbumData(
        id: json["id"],
        albumName: json["albumName"],
        albumImage: json["albumImage"] == null
            ? null
            : AlbumImage.fromJson(json["albumImage"]),
        languageCode: json["languageCode"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        songResponseList: json["songResponseList"] == null
            ? []
            : List<SongResponseList>.from(json["songResponseList"]!
                .map((x) => SongResponseList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "albumName": albumName,
        "albumImage": albumImage?.toJson(),
        "languageCode": languageCode,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "songResponseList": songResponseList == null
            ? []
            : List<dynamic>.from(songResponseList!.map((x) => x.toJson())),
      };
}

class AlbumImage {
  String? fileName;
  String? fileType;
  String? filePath;
  int? fileSizeInBytes;
  String? etag;

  AlbumImage({
    this.fileName,
    this.fileType,
    this.filePath,
    this.fileSizeInBytes,
    this.etag,
  });

  factory AlbumImage.fromJson(Map<String, dynamic> json) => AlbumImage(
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

// class SongResponseList {
//   int? id;
//   String? songName;
//   AlbumImage? songImage;
//   AlbumImage? songAudio;
//   dynamic singerName;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   bool? favourite;
//
//   SongResponseList({
//     this.id,
//     this.songName,
//     this.songImage,
//     this.songAudio,
//     this.singerName,
//     this.createdAt,
//     this.updatedAt,
//     this.favourite,
//   });
//
//   factory SongResponseList.fromJson(Map<String, dynamic> json) => SongResponseList(
//     id: json["id"],
//     songName: json["songName"],
//     songImage: json["songImage"] == null ? null : AlbumImage.fromJson(json["songImage"]),
//     songAudio: json["songAudio"] == null ? null : AlbumImage.fromJson(json["songAudio"]),
//     singerName: json["singerName"],
//     createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
//     updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
//     favourite: json["favourite"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "songName": songName,
//     "songImage": songImage?.toJson(),
//     "songAudio": songAudio?.toJson(),
//     "singerName": singerName,
//     "createdAt": createdAt?.toIso8601String(),
//     "updatedAt": updatedAt?.toIso8601String(),
//     "favourite": favourite,
//   };
// }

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
