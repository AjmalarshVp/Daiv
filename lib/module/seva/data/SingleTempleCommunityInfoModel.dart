class SingleTempleCommunityInfoModel {
  SingleTempleCommunityInfoModel({
    required this.templeId,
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

  final num? templeId;
  final String? templeName;
  final String? templeHistory;
  final String? mythology;
  final TempleThumbnail? templeThumbnail;
  final List<Photo>? deityPhoto;
  final List<Photo>? interiorPhoto;
  final List<Photo>? exteriorPhoto;
  final List<Photo>? eventsPhoto;
  final int? followerCount;
  final String? createdAt;
  final String? updatedAt;
  final bool? join;

  SingleTempleCommunityInfoModel copyWith({
    num? templeId,
    String? templeName,
    String? templeHistory,
    String? mythology,
    TempleThumbnail? templeThumbnail,
    List<Photo>? deityPhoto,
    List<Photo>? interiorPhoto,
    List<Photo>? exteriorPhoto,
    List<Photo>? eventsPhoto,
    int? followerCount,
    String? createdAt,
    String? updatedAt,
    bool? join,
  }) {
    return SingleTempleCommunityInfoModel(
      templeId: templeId ?? this.templeId,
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

  factory SingleTempleCommunityInfoModel.fromJson(Map<String, dynamic> json) {
    return SingleTempleCommunityInfoModel(
      templeId: json["id"],
      templeName: json["templeName"],
      templeHistory: json["templeHistory"]?.toString().replaceAll("\n", " ").trim(),
      mythology: json["mythology"],
      templeThumbnail: json["templeThumbnail"] == null ? null : TempleThumbnail.fromJson(json["templeThumbnail"]),
      deityPhoto: json["deityPhoto"] == null ? [] : List<Photo>.from(json["deityPhoto"].map((x) => Photo.fromJson(x))),
      interiorPhoto: json["interiorPhoto"] == null ? [] : List<Photo>.from(json["interiorPhoto"].map((x) => Photo.fromJson(x))),
      exteriorPhoto: json["exteriorPhoto"] == null ? [] : List<Photo>.from(json["exteriorPhoto"].map((x) => Photo.fromJson(x))),
      eventsPhoto: json["eventsPhoto"] == null ? [] : List<Photo>.from(json["eventsPhoto"].map((x) => Photo.fromJson(x))),
      followerCount: json["followerCount"],
      createdAt: json["createdAt"],
      updatedAt: json["updatedAt"],
      join: json["join"],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": templeId,
    "templeName": templeName,
    "templeHistory": templeHistory,
    "mythology": mythology,
    "templeThumbnail": templeThumbnail?.toJson(),
    "deityPhoto": deityPhoto?.map((x) => x.toJson()).toList(),
    "interiorPhoto": interiorPhoto?.map((x) => x.toJson()).toList(),
    "exteriorPhoto": exteriorPhoto?.map((x) => x.toJson()).toList(),
    "eventsPhoto": eventsPhoto?.map((x) => x.toJson()).toList(),
    "followerCount": followerCount,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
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
  final int? fileSizeInBytes;
  final String? etag;

  factory TempleThumbnail.fromJson(Map<String, dynamic> json) => TempleThumbnail(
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

class Photo {
  Photo({
    required this.fileName,
    required this.fileType,
    required this.filePath,
    required this.fileSizeInBytes,
    required this.etag,
  });

  final String? fileName;
  final String? fileType;
  final String? filePath;
  final int? fileSizeInBytes;
  final String? etag;

  factory Photo.fromJson(Map<String, dynamic> json) => Photo(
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
