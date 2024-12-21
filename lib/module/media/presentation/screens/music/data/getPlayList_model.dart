// To parse this JSON data, do
//
//     final playList = playListFromJson(jsonString);

import 'dart:convert';

import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';

PlayList playListFromJson(String str) => PlayList.fromJson(json.decode(str));

String playListToJson(PlayList data) => json.encode(data.toJson());

class PlayList {
  List<PlayListData>? content;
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

  PlayList({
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

  factory PlayList.fromJson(Map<String, dynamic> json) => PlayList(
        content: json["content"] == null
            ? []
            : List<PlayListData>.from(
                json["content"]!.map((x) => PlayListData.fromJson(x))),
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

class PlayListData {
  int? id;
  int? userId;
  String? playlistName;
  List<SongResponseList>? songs;
  DateTime? createdAt;
  DateTime? updatedAt;

  PlayListData({
    this.id,
    this.userId,
    this.playlistName,
    this.songs,
    this.createdAt,
    this.updatedAt,
  });

  factory PlayListData.fromJson(Map<String, dynamic> json) => PlayListData(
        id: json["id"],
        userId: json["userId"],
        playlistName: json["playlistName"],
        songs: json["songs"] == null
            ? []
            : List<SongResponseList>.from(
                json["songs"]!.map((x) => SongResponseList.fromJson(x))),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "playlistName": playlistName,
        "songs": songs == null
            ? []
            : List<dynamic>.from(songs!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}

// class Song {
//   int? id;
//   String? songName;
//   SongAudioClass? songImage;
//   SongAudioClass? songAudio;
//   String? singerName;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   bool? favourite;
//
//   Song({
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
//   factory Song.fromJson(Map<String, dynamic> json) => Song(
//     id: json["id"],
//     songName: json["songName"],
//     songImage: json["songImage"] == null ? null : SongAudioClass.fromJson(json["songImage"]),
//     songAudio: json["songAudio"] == null ? null : SongAudioClass.fromJson(json["songAudio"]),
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

class SongAudioClass {
  String? fileName;
  String? fileType;
  String? filePath;
  int? fileSizeInBytes;
  String? etag;

  SongAudioClass({
    this.fileName,
    this.fileType,
    this.filePath,
    this.fileSizeInBytes,
    this.etag,
  });

  factory SongAudioClass.fromJson(Map<String, dynamic> json) => SongAudioClass(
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
  int? pageNumber;
  int? pageSize;
  Sort? sort;
  int? offset;
  bool? paged;
  bool? unpaged;

  Pageable({
    this.pageNumber,
    this.pageSize,
    this.sort,
    this.offset,
    this.paged,
    this.unpaged,
  });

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
