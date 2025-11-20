import 'dart:convert';

GetTempleById getTempleByIdFromJson(String str) =>
    GetTempleById.fromJson(json.decode(str));

String getTempleByIdToJson(GetTempleById data) => json.encode(data.toJson());

class GetTempleById {
  final List<GetTempleByIdContent>? content;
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

  GetTempleById({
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

  factory GetTempleById.fromJson(Map<String, dynamic> json) => GetTempleById(

    content: json["content"] == null
        ? []
        : List<GetTempleByIdContent>.from(
        json["content"].map((x) => GetTempleByIdContent.fromJson(x))),
    pageable: json["pageable"] is Map<String, dynamic>
        ? Pageable.fromJson(json["pageable"])
        : null, // <-- handles string like "INSTANCE"
        // content: json["content"] == null
        //     ? []
        //     : List<GetTempleByIdContent>.from(
        //         json["content"]!.map((x) => GetTempleByIdContent.fromJson(x))),
        // pageable: json["pageable"] == null
        //     ? null
        //     : Pageable.fromJson(json["pageable"]),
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

class GetTempleByIdContent {
  final int? id;
  final dynamic imageUrl;
  final String? name;

  GetTempleByIdContent({
    this.id,
    this.imageUrl,
    this.name,
  });

  factory GetTempleByIdContent.fromJson(Map<String, dynamic> json) =>
      GetTempleByIdContent(
        id: json["id"],
        imageUrl: json["imageUrl"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "imageUrl": imageUrl,
        "name": name,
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
