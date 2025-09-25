// To parse this JSON data, do
//
//     final homeScreenPuja = homeScreenPujaFromJson(jsonString);

import 'dart:convert';

HomeScreenPuja homeScreenPujaFromJson(String str) =>
    HomeScreenPuja.fromJson(json.decode(str));

String homeScreenPujaToJson(HomeScreenPuja data) => json.encode(data.toJson());

class HomeScreenPuja {
  List<HomeScreenPujaList>? content;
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

  HomeScreenPuja({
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

  factory HomeScreenPuja.fromJson(Map<String, dynamic> json) => HomeScreenPuja(
        content: json["content"] == null
            ? []
            : List<HomeScreenPujaList>.from(
                json["content"]!.map((x) => HomeScreenPujaList.fromJson(x))),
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

class HomeScreenPujaList {
  int? id;
  String? pujaTitle;
  String? thumbnailImage;
  int? parentId;

  HomeScreenPujaList({
    this.id,
    this.pujaTitle,
    this.thumbnailImage,
    this.parentId,
  });

  factory HomeScreenPujaList.fromJson(Map<String, dynamic> json) =>
      HomeScreenPujaList(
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
