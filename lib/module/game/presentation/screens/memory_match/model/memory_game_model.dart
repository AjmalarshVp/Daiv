class MemoryGameModel {
  List<GameLevels> content;
  Pageable pageable;
  int totalPages;
  int totalElements;
  bool last;
  int size;
  int number;
  Sort sort;
  int numberOfElements;
  bool first;
  bool empty;

  MemoryGameModel({
    required this.content,
    required this.pageable,
    required this.totalPages,
    required this.totalElements,
    required this.last,
    required this.size,
    required this.number,
    required this.sort,
    required this.numberOfElements,
    required this.first,
    required this.empty,
  });

  factory MemoryGameModel.fromJson(Map<String, dynamic> json) =>
      MemoryGameModel(
        content: List<GameLevels>.from(
            json["content"].map((x) => GameLevels.fromJson(x))),
        pageable: Pageable.fromJson(json["pageable"]),
        totalPages: json["totalPages"],
        totalElements: json["totalElements"],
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
        "totalPages": totalPages,
        "totalElements": totalElements,
        "last": last,
        "size": size,
        "number": number,
        "sort": sort.toJson(),
        "numberOfElements": numberOfElements,
        "first": first,
        "empty": empty,
      };
}

class GameLevels {
  int id;
  List<AllGameImage> allImages;
  DateTime createdAt;
  DateTime updatedAt;
  int currentLevel;
  int sequenceLevel;
  bool locked;
  bool completed;

  GameLevels({
    required this.id,
    required this.allImages,
    required this.createdAt,
    required this.updatedAt,
    required this.currentLevel,
    required this.sequenceLevel,
    required this.locked,
    required this.completed,
  });

  factory GameLevels.fromJson(Map<String, dynamic> json) => GameLevels(
        id: json["id"],
        allImages: json["allImages"] == null
            ? []
            : List<AllGameImage>.from(
                json["allImages"]!.map((x) => AllGameImage.fromJson(x))),
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        currentLevel: json["currentLevel"],
        sequenceLevel: json["sequenceLevel"],
        locked: json["locked"],
        completed: json["completed"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "allImages": allImages == null
            ? []
            : List<dynamic>.from(allImages.map((x) => x.toJson())),
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
        "currentLevel": currentLevel,
        "sequenceLevel": sequenceLevel,
        "locked": locked,
        "completed": completed,
      };
}

class AllGameImage {
  String fileName;
  FileType fileType;
  String filePath;
  int fileSizeInBytes;
  String pairId;
  String etag;

  AllGameImage({
    required this.fileName,
    required this.fileType,
    required this.filePath,
    required this.fileSizeInBytes,
    required this.pairId,
    required this.etag,
  });

  factory AllGameImage.fromJson(Map<String, dynamic> json) => AllGameImage(
        fileName: json["fileName"],
        fileType: fileTypeValues.map[json["fileType"]]!,
        filePath: json["filePath"],
        fileSizeInBytes: json["fileSizeInBytes"],
        pairId: json["pairId"],
        etag: json["etag"],
      );

  Map<String, dynamic> toJson() => {
        "fileName": fileName,
        "fileType": fileTypeValues.reverse[fileType],
        "filePath": filePath,
        "fileSizeInBytes": fileSizeInBytes,
        "pairId": pairId,
        "etag": etag,
      };
}

enum FileType { IMAGE_JPEG, IMAGE_PNG }

final fileTypeValues = EnumValues(
    {"image/jpeg": FileType.IMAGE_JPEG, "image/png": FileType.IMAGE_PNG});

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

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
