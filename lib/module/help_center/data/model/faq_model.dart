class FaqModel {
  FaqModel({
    required this.totalPages,
    required this.totalElements,
    required this.size,
    required this.content,
    required this.number,
    required this.sort,
    required this.numberOfElements,
    required this.pageable,
    required this.first,
    required this.last,
    required this.empty,
  });

  final num? totalPages;
  final num? totalElements;
  final num? size;
  final List<Content> content;
  final num? number;
  final Sort? sort;
  final num? numberOfElements;
  final Pageable? pageable;
  final bool? first;
  final bool? last;
  final bool? empty;

  FaqModel copyWith({
    num? totalPages,
    num? totalElements,
    num? size,
    List<Content>? content,
    num? number,
    Sort? sort,
    num? numberOfElements,
    Pageable? pageable,
    bool? first,
    bool? last,
    bool? empty,
  }) {
    return FaqModel(
      totalPages: totalPages ?? this.totalPages,
      totalElements: totalElements ?? this.totalElements,
      size: size ?? this.size,
      content: content ?? this.content,
      number: number ?? this.number,
      sort: sort ?? this.sort,
      numberOfElements: numberOfElements ?? this.numberOfElements,
      pageable: pageable ?? this.pageable,
      first: first ?? this.first,
      last: last ?? this.last,
      empty: empty ?? this.empty,
    );
  }

  factory FaqModel.fromJson(Map<String, dynamic> json) {
    return FaqModel(
      totalPages: json["totalPages"],
      totalElements: json["totalElements"],
      size: json["size"],
      content: json["content"] == null ? [] : List<Content>.from(json["content"]!.map((x) => Content.fromJson(x))),
      number: json["number"],
      sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
      numberOfElements: json["numberOfElements"],
      pageable: json["pageable"] == null ? null : Pageable.fromJson(json["pageable"]),
      first: json["first"],
      last: json["last"],
      empty: json["empty"],
    );
  }

  Map<String, dynamic> toJson() => {
    "totalPages": totalPages,
    "totalElements": totalElements,
    "size": size,
    "content": content.map((x) => x?.toJson()).toList(),
    "number": number,
    "sort": sort?.toJson(),
    "numberOfElements": numberOfElements,
    "pageable": pageable?.toJson(),
    "first": first,
    "last": last,
    "empty": empty,
  };
}

class Content {
  Content({
    required this.id,
    required this.question,
    required this.answer,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? id;
  final String? question;
  final String? answer;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Content copyWith({
    int? id,
    String? question,
    String? answer,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Content(
      id: id ?? this.id,
      question: question ?? this.question,
      answer: answer ?? this.answer,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory Content.fromJson(Map<String, dynamic> json) {
    return Content(
      id: json["id"],
      question: json["question"],
      answer: json["answer"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "question": question,
    "answer": answer,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
  };
}

class Pageable {
  Pageable({
    required this.offset,
    required this.sort,
    required this.paged,
    required this.pageNumber,
    required this.pageSize,
    required this.unpaged,
  });

  final num? offset;
  final Sort? sort;
  final bool? paged;
  final num? pageNumber;
  final num? pageSize;
  final bool? unpaged;

  Pageable copyWith({
    num? offset,
    Sort? sort,
    bool? paged,
    num? pageNumber,
    num? pageSize,
    bool? unpaged,
  }) {
    return Pageable(
      offset: offset ?? this.offset,
      sort: sort ?? this.sort,
      paged: paged ?? this.paged,
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
      unpaged: unpaged ?? this.unpaged,
    );
  }

  factory Pageable.fromJson(Map<String, dynamic> json) {
    return Pageable(
      offset: json["offset"],
      sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
      paged: json["paged"],
      pageNumber: json["pageNumber"],
      pageSize: json["pageSize"],
      unpaged: json["unpaged"],
    );
  }

  Map<String, dynamic> toJson() => {
    "offset": offset,
    "sort": sort?.toJson(),
    "paged": paged,
    "pageNumber": pageNumber,
    "pageSize": pageSize,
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
