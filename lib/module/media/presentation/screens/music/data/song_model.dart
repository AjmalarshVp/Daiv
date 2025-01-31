import 'dart:convert';

SongModel songModelFromJson(String str) => SongModel.fromJson(json.decode(str));

String songModelToJson(SongModel data) => json.encode(data.toJson());

class SongModel {
  int? id;
  String? name;
  SongImage? image;
  String? languageCode;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<SongResponseList>? songResponseList;

  SongModel({
    this.id,
    this.name,
    this.image,
    this.languageCode,
    this.createdAt,
    this.updatedAt,
    this.songResponseList,
  });

  factory SongModel.fromJson(Map<String, dynamic> json) => SongModel(
        id: json["id"],
        name: json["name"],
        image: json["image"] == null ? null : SongImage.fromJson(json["image"]),
        languageCode: json["languageCode"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        songResponseList: json["songResponseList"] == null
            ? json["songs"] == null
                ? []
                : List<SongResponseList>.from(
                    json["songs"]!.map((x) => SongResponseList.fromJson(x)))
            : List<SongResponseList>.from(json["songResponseList"]!
                .map((x) => SongResponseList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image?.toJson(),
        "languageCode": languageCode,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "songResponseList": songResponseList == null
            ? []
            : List<dynamic>.from(songResponseList!.map((x) => x.toJson())),
      };
}

class SongImage {
  String? fileName;
  String? fileType;
  String? filePath;
  int? fileSizeInBytes;
  String? etag;

  SongImage({
    this.fileName,
    this.fileType,
    this.filePath,
    this.fileSizeInBytes,
    this.etag,
  });

  factory SongImage.fromJson(Map<String, dynamic> json) => SongImage(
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

class SongResponseList {
  int? id;
  String? songName;
  SongImage? songImage;
  SongImage? songAudio;
  String? singerName;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool? favourite;

  SongResponseList({
    this.id,
    this.songName,
    this.songImage,
    this.songAudio,
    this.singerName,
    this.createdAt,
    this.updatedAt,
    this.favourite,
  });

  factory SongResponseList.fromJson(Map<String, dynamic> json) =>
      SongResponseList(
        id: json["id"],
        songName: json["songName"],
        songImage: json["songImage"] == null
            ? null
            : SongImage.fromJson(json["songImage"]),
        songAudio: json["songAudio"] == null
            ? null
            : SongImage.fromJson(json["songAudio"]),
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
