// To parse this JSON data, do
//
//     final homePujaBookModel = homePujaBookModelFromJson(jsonString);

import 'dart:convert';

HomePujaBookModel homePujaBookModelFromJson(String str) => HomePujaBookModel.fromJson(json.decode(str));

String homePujaBookModelToJson(HomePujaBookModel data) => json.encode(data.toJson());

class HomePujaBookModel {
  List<PujaContent>? content;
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

  HomePujaBookModel({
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

  factory HomePujaBookModel.fromJson(Map<String, dynamic> json) => HomePujaBookModel(
    content: json["content"] == null ? [] : List<PujaContent>.from(json["content"]!.map((x) => PujaContent.fromJson(x))),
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

class  PujaContent {
  int? id;
  String? pujaTitle;
  String? thumbnailImage;
  int? parentId;

  PujaContent({
    this.id,
    this.pujaTitle,
    this.thumbnailImage,
    this.parentId,
  });

  factory PujaContent.fromJson(Map<String, dynamic> json) => PujaContent(
    id: json["id"],
    pujaTitle: json["pujaTitle"],
    thumbnailImage: json["thumbnailImage"],
    parentId: json["parentId"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "pujaTitle": pujaTitle,
    "thumbnailImage": thumbnailImage,
    "parentId": parentId,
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
