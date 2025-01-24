class GetQuizModel {
  GetQuizModel({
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
    required this.timeLeft,
    required this.played,
  });

  final List<Questions> content;
  final Pageable? pageable;
  final num? totalPages;
  final num? totalElements;
  final bool? last;
  final num? size;
  final num? number;
  final Sort? sort;
  final num? numberOfElements;
  final bool? first;
  final bool? empty;
  final String? timeLeft;
  final bool? played;

  GetQuizModel copyWith({
    List<Questions>? content,
    Pageable? pageable,
    num? totalPages,
    num? totalElements,
    bool? last,
    num? size,
    num? number,
    Sort? sort,
    num? numberOfElements,
    bool? first,
    bool? empty,
    String? timeLeft,
    bool? played,
  }) {
    return GetQuizModel(
      content: content ?? this.content,
      pageable: pageable ?? this.pageable,
      totalPages: totalPages ?? this.totalPages,
      totalElements: totalElements ?? this.totalElements,
      last: last ?? this.last,
      size: size ?? this.size,
      number: number ?? this.number,
      sort: sort ?? this.sort,
      numberOfElements: numberOfElements ?? this.numberOfElements,
      first: first ?? this.first,
      empty: empty ?? this.empty,
      timeLeft: timeLeft ?? this.timeLeft,
      played: played ?? this.played,
    );
  }

  factory GetQuizModel.fromJson(Map<String, dynamic> json) {
    return GetQuizModel(
      content: json["content"] == null
          ? []
          : List<Questions>.from(
              json["content"]!.map((x) => Questions.fromJson(x))),
      pageable:
          json["pageable"] == null ? null : Pageable.fromJson(json["pageable"]),
      totalPages: json["totalPages"],
      totalElements: json["totalElements"],
      last: json["last"],
      size: json["size"],
      number: json["number"],
      sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
      numberOfElements: json["numberOfElements"],
      first: json["first"],
      empty: json["empty"],
      timeLeft: json["timeLeft"],
      played: json["played"],
    );
  }

  Map<String, dynamic> toJson() => {
        "content": content.map((x) => x?.toJson()).toList(),
        "pageable": pageable?.toJson(),
        "totalPages": totalPages,
        "totalElements": totalElements,
        "last": last,
        "size": size,
        "number": number,
        "sort": sort?.toJson(),
        "numberOfElements": numberOfElements,
        "first": first,
        "empty": empty,
        "timeLeft": timeLeft,
        "played": played,
      };
}

class Questions {
  Questions({
    required this.id,
    required this.uploadDate,
    required this.question,
    required this.options,
    required this.answer,
    required this.language,
    required this.image,
    required this.pointsAwarded,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? id;
  final DateTime? uploadDate;
  final String? question;
  final List<String> options;
  final String? answer;
  final String? language;
  final Image? image;
  final num? pointsAwarded;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Questions copyWith({
    int? id,
    DateTime? uploadDate,
    String? question,
    List<String>? options,
    String? answer,
    String? language,
    Image? image,
    num? pointsAwarded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Questions(
      id: id ?? this.id,
      uploadDate: uploadDate ?? this.uploadDate,
      question: question ?? this.question,
      options: options ?? this.options,
      answer: answer ?? this.answer,
      language: language ?? this.language,
      image: image ?? this.image,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory Questions.fromJson(Map<String, dynamic> json) {
    return Questions(
      id: json["id"],
      uploadDate: DateTime.tryParse(json["uploadDate"] ?? ""),
      question: json["question"],
      options: json["options"] == null
          ? []
          : List<String>.from(json["options"]!.map((x) => x)),
      answer: json["answer"],
      language: json["language"],
      image: json["image"] == null ? null : Image.fromJson(json["image"]),
      pointsAwarded: json["pointsAwarded"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "uploadDate":
            "${uploadDate?.year.toString().padLeft(4, '0')}-${uploadDate?.month.toString().padLeft(2, '0')}-${uploadDate?.day.toString().padLeft(2, '0')}",
        "question": question,
        "options": options.map((x) => x).toList(),
        "answer": answer,
        "language": language,
        "image": image?.toJson(),
        "pointsAwarded": pointsAwarded,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}

class Image {
  Image({
    required this.fileName,
    required this.fileType,
    required this.filePath,
    required this.fileSizeInBytes,
    required this.pairId,
    required this.etag,
  });

  final String? fileName;
  final String? fileType;
  final String? filePath;
  final num? fileSizeInBytes;
  final String? pairId;
  final String? etag;

  Image copyWith({
    String? fileName,
    String? fileType,
    String? filePath,
    num? fileSizeInBytes,
    String? pairId,
    String? etag,
  }) {
    return Image(
      fileName: fileName ?? this.fileName,
      fileType: fileType ?? this.fileType,
      filePath: filePath ?? this.filePath,
      fileSizeInBytes: fileSizeInBytes ?? this.fileSizeInBytes,
      pairId: pairId ?? this.pairId,
      etag: etag ?? this.etag,
    );
  }

  factory Image.fromJson(Map<String, dynamic> json) {
    return Image(
      fileName: json["fileName"],
      fileType: json["fileType"],
      filePath: json["filePath"],
      fileSizeInBytes: json["fileSizeInBytes"],
      pairId: json["pairId"],
      etag: json["etag"],
    );
  }

  Map<String, dynamic> toJson() => {
        "fileName": fileName,
        "fileType": fileType,
        "filePath": filePath,
        "fileSizeInBytes": fileSizeInBytes,
        "pairId": pairId,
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

  factory Pageable.fromJson(Map<String, dynamic> json) {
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

  factory Sort.fromJson(Map<String, dynamic> json) {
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
