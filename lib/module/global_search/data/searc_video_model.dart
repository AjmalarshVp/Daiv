import 'dart:convert';

class VideoSearchModel {
  final List<SearchVideoModel>? content;
  final Pageable? pageable;
  final int? totalElements;
  final int? totalPages;
  final bool? last;
  final int? size;
  final int? number;
  final Sort? sort;
  final int? numberOfElements;
  final bool? first;
  final bool? empty;

  VideoSearchModel({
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

  factory VideoSearchModel.fromRawJson(String str) =>
      VideoSearchModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory VideoSearchModel.fromJson(Map<String, dynamic> json) =>
      VideoSearchModel(
        content: json["content"] == null
            ? []
            : List<SearchVideoModel>.from(
                json["content"]!.map((x) => SearchVideoModel.fromJson(x))),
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

class SearchVideoModel {
  final int? id;
  final String? title;
  final String? description;
  final String? categoryName;
  final int? categoryId;
  final String? videoUrl;
  final String? thumbNailUrl;
  final bool? favourite;
  final int? durationInSecs;

  SearchVideoModel({
    this.id,
    this.title,
    this.description,
    this.categoryName,
    this.categoryId,
    this.videoUrl,
    this.thumbNailUrl,
    this.favourite,
    this.durationInSecs,
  });

  factory SearchVideoModel.fromRawJson(String str) =>
      SearchVideoModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SearchVideoModel.fromJson(Map<String, dynamic> json) =>
      SearchVideoModel(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        categoryName: json["categoryName"],
        categoryId: json["categoryId"],
        videoUrl: json["videoUrl"],
        thumbNailUrl: json["thumbNailUrl"],
        favourite: json["favourite"],
        durationInSecs: json["durationInSecs"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "categoryName": categoryName,
        "categoryId": categoryId,
        "videoUrl": videoUrl,
        "thumbNailUrl": thumbNailUrl,
        "favourite": favourite,
        "durationInSecs": durationInSecs,
      };
}

class Pageable {
  final int? pageNumber;
  final int? pageSize;
  final Sort? sort;
  final int? offset;
  final bool? paged;
  final bool? unpaged;

  Pageable({
    this.pageNumber,
    this.pageSize,
    this.sort,
    this.offset,
    this.paged,
    this.unpaged,
  });

  factory Pageable.fromRawJson(String str) =>
      Pageable.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
  final bool? empty;
  final bool? sorted;
  final bool? unsorted;

  Sort({
    this.empty,
    this.sorted,
    this.unsorted,
  });

  factory Sort.fromRawJson(String str) => Sort.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
