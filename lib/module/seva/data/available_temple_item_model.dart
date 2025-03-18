class AvailableTypeTempleModel {
  AvailableTypeTempleModel({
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

  final List<Content> content;
  final Pageable? pageable;
  final num? totalElements;
  final num? totalPages;
  final bool? last;
  final num? size;
  final num? number;
  final Sort? sort;
  final num? numberOfElements;
  final bool? first;
  final bool? empty;

  AvailableTypeTempleModel copyWith({
    List<Content>? content,
    Pageable? pageable,
    num? totalElements,
    num? totalPages,
    bool? last,
    num? size,
    num? number,
    Sort? sort,
    num? numberOfElements,
    bool? first,
    bool? empty,
  }) {
    return AvailableTypeTempleModel(
      content: content ?? this.content,
      pageable: pageable ?? this.pageable,
      totalElements: totalElements ?? this.totalElements,
      totalPages: totalPages ?? this.totalPages,
      last: last ?? this.last,
      size: size ?? this.size,
      number: number ?? this.number,
      sort: sort ?? this.sort,
      numberOfElements: numberOfElements ?? this.numberOfElements,
      first: first ?? this.first,
      empty: empty ?? this.empty,
    );
  }

  factory AvailableTypeTempleModel.fromJson(Map<String, dynamic> json){
    return AvailableTypeTempleModel(
      content: json["content"] == null ? [] : List<Content>.from(json["content"]!.map((x) => Content.fromJson(x))),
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
  }

  Map<String, dynamic> toJson() => {
    "content": content.map((x) => x?.toJson()).toList(),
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

class Content {
  Content({
    required this.templeId,
    required this.templeName,
    required this.templeHistory,
    required this.mainDeityName,
    required this.itemType,
    required this.address,
    required this.state,
    required this.city,
    required this.rating,
    required this.templeThumbnailUrl,
    required this.favourite,
  });

  final num? templeId;
  final String? templeName;
  final String? mainDeityName;
  final String? itemType;
  final String? address;
  final String? state;
  final String? city;
  final String? templeHistory;
  final num? rating;
  final String? templeThumbnailUrl;
  final bool? favourite;


  Content copyWith({
    num? templeId,
    String? templeName,
    String? mainDeityName,
    String? itemType,
    String? address,
    String? state,
    String? city,
    String? templeHistory,
    num? rating,
    String? templeThumbnailUrl,
    bool? favourite,
  }) {
    return Content(
      templeId: templeId ?? this.templeId,
      templeName: templeName ?? this.templeName,
      mainDeityName: mainDeityName ?? this.mainDeityName,
      itemType: itemType ?? this.itemType,
      address: address ?? this.address,
      state: state ?? this.state,
      city: city ?? this.city,
      templeHistory: templeHistory ?? this.templeHistory,
      rating: rating ?? this.rating,
      templeThumbnailUrl: templeThumbnailUrl ?? this.templeThumbnailUrl,
      favourite: favourite ?? this.favourite,
    );
  }

  factory Content.fromJson(Map<String, dynamic> json){
    return Content(
      templeId: json["templeId"],
      templeName: json["templeName"],
      mainDeityName: json["mainDeityName"],
      itemType: json["itemType"],
      address: json["address"],
      state: json["state"],
      city: json["city"],
      templeHistory: json["templeHistory"],
      rating: json["rating"],
      templeThumbnailUrl: json["templeThumbnailUrl"],
      favourite: json["favourite"],
    );
  }

  Map<String, dynamic> toJson() => {
    "templeId": templeId,
    "templeName": templeName,
    "mainDeityName": mainDeityName,
    "itemType": itemType,
    "address": address,
    "state": state,
    "city": city,
    "templeHistory": templeHistory,
    "rating": rating,
    "templeThumbnailUrl": templeThumbnailUrl,
    "favourite": favourite,
  };

}

class Pageable {
  Pageable({
    required this.pageNumber,
    required this.pageSize,
    required this.sort,
    required this.offset,
    required this.unpaged,
    required this.paged,
  });

  final num? pageNumber;
  final num? pageSize;
  final Sort? sort;
  final num? offset;
  final bool? unpaged;
  final bool? paged;

  Pageable copyWith({
    num? pageNumber,
    num? pageSize,
    Sort? sort,
    num? offset,
    bool? unpaged,
    bool? paged,
  }) {
    return Pageable(
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
      sort: sort ?? this.sort,
      offset: offset ?? this.offset,
      unpaged: unpaged ?? this.unpaged,
      paged: paged ?? this.paged,
    );
  }

  factory Pageable.fromJson(Map<String, dynamic> json){
    return Pageable(
      pageNumber: json["pageNumber"],
      pageSize: json["pageSize"],
      sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
      offset: json["offset"],
      unpaged: json["unpaged"],
      paged: json["paged"],
    );
  }

  Map<String, dynamic> toJson() => {
    "pageNumber": pageNumber,
    "pageSize": pageSize,
    "sort": sort?.toJson(),
    "offset": offset,
    "unpaged": unpaged,
    "paged": paged,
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
