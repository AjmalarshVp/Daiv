class AllDeityModel {
  AllDeityModel({
    required this.totalElements,
    required this.totalPages,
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

  final num? totalElements;
  final num? totalPages;
  final num? size;
  final List<Content> content;
  final num? number;
  final Sort? sort;
  final num? numberOfElements;
  final Pageable? pageable;
  final bool? first;
  final bool? last;
  final bool? empty;

  AllDeityModel copyWith({
    num? totalElements,
    num? totalPages,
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
    return AllDeityModel(
      totalElements: totalElements ?? this.totalElements,
      totalPages: totalPages ?? this.totalPages,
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

  factory AllDeityModel.fromJson(Map<String, dynamic> json){
    return AllDeityModel(
      totalElements: json["totalElements"],
      totalPages: json["totalPages"],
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
    "totalElements": totalElements,
    "totalPages": totalPages,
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
    required this.dietyName,
    required this.dietyUrl,
  });

  final String? dietyName;
  final String? dietyUrl;

  Content copyWith({
    String? dietyName,
    String? dietyUrl,
  }) {
    return Content(
      dietyName: dietyName ?? this.dietyName,
      dietyUrl: dietyUrl ?? this.dietyUrl,
    );
  }

  factory Content.fromJson(Map<String, dynamic> json){
    return Content(
      dietyName: json["dietyName"],
      dietyUrl: json["dietyUrl"],
    );
  }

  Map<String, dynamic> toJson() => {
    "dietyName": dietyName,
    "dietyUrl": dietyUrl,
  };

}

class Pageable {
  Pageable({
    required this.offset,
    required this.sort,
    required this.unpaged,
    required this.paged,
    required this.pageNumber,
    required this.pageSize,
  });

  final num? offset;
  final Sort? sort;
  final bool? unpaged;
  final bool? paged;
  final num? pageNumber;
  final num? pageSize;

  Pageable copyWith({
    num? offset,
    Sort? sort,
    bool? unpaged,
    bool? paged,
    num? pageNumber,
    num? pageSize,
  }) {
    return Pageable(
      offset: offset ?? this.offset,
      sort: sort ?? this.sort,
      unpaged: unpaged ?? this.unpaged,
      paged: paged ?? this.paged,
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
    );
  }

  factory Pageable.fromJson(Map<String, dynamic> json){
    return Pageable(
      offset: json["offset"],
      sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
      unpaged: json["unpaged"],
      paged: json["paged"],
      pageNumber: json["pageNumber"],
      pageSize: json["pageSize"],
    );
  }

  Map<String, dynamic> toJson() => {
    "offset": offset,
    "sort": sort?.toJson(),
    "unpaged": unpaged,
    "paged": paged,
    "pageNumber": pageNumber,
    "pageSize": pageSize,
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

  factory Sort.fromJson(Map<String, dynamic> json){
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
