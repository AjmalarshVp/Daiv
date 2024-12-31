class MusicItem {
  final String title;
  final String artistName;
  final String imageUrl;

  MusicItem({
    required this.title,
    required this.artistName,
    required this.imageUrl,
  });
}

class FavMusicModel {
  List<MusicContent> content;
  Pageable pageable;
  int totalElements;
  int totalPages;
  bool last;
  int size;
  int number;
  Sort sort;
  int numberOfElements;
  bool first;
  bool empty;

  FavMusicModel({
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

  factory FavMusicModel.fromJson(Map<String, dynamic> json) => FavMusicModel(
        content: List<MusicContent>.from(
            json["content"].map((x) => MusicContent.fromJson(x))),
        pageable: Pageable.fromJson(json["pageable"]),
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        last: json["last"],
        size: json["size"],
        number: json["number"],
        sort: Sort.fromJson(json["sort"]),
        numberOfElements: json["numberOfElements"],
        first: json["first"],
        empty: json["empty"],
      );

  Map<String, dynamic> toJson() => {
        "content": List<dynamic>.from(content.map((x) => x.toJson())),
        "pageable": pageable.toJson(),
        "totalElements": totalElements,
        "totalPages": totalPages,
        "last": last,
        "size": size,
        "number": number,
        "sort": sort.toJson(),
        "numberOfElements": numberOfElements,
        "first": first,
        "empty": empty,
      };
}

class MusicContent {
  int id;
  String songName;
  Song songImage;
  Song songAudio;
  String singerName;
  DateTime createdAt;
  DateTime updatedAt;
  bool favourite;

  MusicContent({
    required this.id,
    required this.songName,
    required this.songImage,
    required this.songAudio,
    required this.singerName,
    required this.createdAt,
    required this.updatedAt,
    required this.favourite,
  });

  factory MusicContent.fromJson(Map<String, dynamic> json) => MusicContent(
        id: json["id"],
        songName: json["songName"],
        songImage: Song.fromJson(json["songImage"]),
        songAudio: Song.fromJson(json["songAudio"]),
        singerName: json["singerName"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        favourite: json["favourite"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "songName": songName,
        "songImage": songImage.toJson(),
        "songAudio": songAudio.toJson(),
        "singerName": singerName,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
        "favourite": favourite,
      };
}

class Song {
  String fileName;
  String fileType;
  String filePath;
  int fileSizeInBytes;
  String etag;

  Song({
    required this.fileName,
    required this.fileType,
    required this.filePath,
    required this.fileSizeInBytes,
    required this.etag,
  });

  factory Song.fromJson(Map<String, dynamic> json) => Song(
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
  int pageNumber;
  int pageSize;
  Sort sort;
  int offset;
  bool paged;
  bool unpaged;

  Pageable({
    required this.pageNumber,
    required this.pageSize,
    required this.sort,
    required this.offset,
    required this.paged,
    required this.unpaged,
  });

  factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        sort: Sort.fromJson(json["sort"]),
        offset: json["offset"],
        paged: json["paged"],
        unpaged: json["unpaged"],
      );

  Map<String, dynamic> toJson() => {
        "pageNumber": pageNumber,
        "pageSize": pageSize,
        "sort": sort.toJson(),
        "offset": offset,
        "paged": paged,
        "unpaged": unpaged,
      };
}

class Sort {
  bool empty;
  bool sorted;
  bool unsorted;

  Sort({
    required this.empty,
    required this.sorted,
    required this.unsorted,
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
