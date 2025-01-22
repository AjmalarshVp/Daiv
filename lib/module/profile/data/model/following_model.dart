// // To parse this JSON data, do
// //
// //     final followerDetails = followerDetailsFromJson(jsonString);
//
// import 'dart:convert';
//
// FollowingDetails followerDetailsFromJson(String str) =>
//     FollowingDetails.fromJson(json.decode(str));
//
// String followerDetailsToJson(FollowingDetails data) =>
//     json.encode(data.toJson());
//
// class FollowingDetails {
//   int? totalElements;
//   int? totalPages;
//   int? size;
//   List<FollowingDataModel>? content;
//   int? number;
//   Sort? sort;
//   int? numberOfElements;
//   Pageable? pageable;
//   bool? first;
//   bool? last;
//   bool? empty;
//
//   FollowingDetails({
//     this.totalElements,
//     this.totalPages,
//     this.size,
//     this.content,
//     this.number,
//     this.sort,
//     this.numberOfElements,
//     this.pageable,
//     this.first,
//     this.last,
//     this.empty,
//   });
//
//   factory FollowingDetails.fromJson(Map<String, dynamic> json) =>
//       FollowingDetails(
//         totalElements: json["totalElements"],
//         totalPages: json["totalPages"],
//         size: json["size"],
//         content: json["content"] == null
//             ? []
//             : List<FollowingDataModel>.from(
//                 json["content"]!.map((x) => FollowingDataModel.fromJson(x))),
//         number: json["number"],
//         sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
//         numberOfElements: json["numberOfElements"],
//         pageable: json["pageable"] == null
//             ? null
//             : Pageable.fromJson(json["pageable"]),
//         first: json["first"],
//         last: json["last"],
//         empty: json["empty"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "totalElements": totalElements,
//         "totalPages": totalPages,
//         "size": size,
//         "content": content == null
//             ? []
//             : List<dynamic>.from(content!.map((x) => x.toJson())),
//         "number": number,
//         "sort": sort?.toJson(),
//         "numberOfElements": numberOfElements,
//         "pageable": pageable?.toJson(),
//         "first": first,
//         "last": last,
//         "empty": empty,
//       };
// }
//
// class FollowingDataModel {
//   int? id;
//   int? followingId;
//   String? followingName;
//   String? followingUrl;
//   DateTime? createdAt;
//   bool? following;
//
//   FollowingDataModel({
//     this.id,
//     this.followingId,
//     this.followingName,
//     this.followingUrl,
//     this.createdAt,
//     this.following,
//   });
//
//   factory FollowingDataModel.fromJson(Map<String, dynamic> json) =>
//       FollowingDataModel(
//         id: json["id"],
//         followingId: json["followingId"],
//         followingName: json["followingName"],
//         followingUrl: json["followingUrl"],
//         createdAt: json["createdAt"] == null
//             ? null
//             : DateTime.parse(json["createdAt"]),
//         following: json["following"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "followingId": followingId,
//         "followingName": followingName,
//         "followingUrl": followingUrl,
//         "createdAt": createdAt?.toIso8601String(),
//         "following": following,
//       };
// }
//
// class Pageable {
//   int? offset;
//   Sort? sort;
//   bool? paged;
//   int? pageNumber;
//   int? pageSize;
//   bool? unpaged;
//
//   Pageable({
//     this.offset,
//     this.sort,
//     this.paged,
//     this.pageNumber,
//     this.pageSize,
//     this.unpaged,
//   });
//
//   factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
//         offset: json["offset"],
//         sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
//         paged: json["paged"],
//         pageNumber: json["pageNumber"],
//         pageSize: json["pageSize"],
//         unpaged: json["unpaged"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "offset": offset,
//         "sort": sort?.toJson(),
//         "paged": paged,
//         "pageNumber": pageNumber,
//         "pageSize": pageSize,
//         "unpaged": unpaged,
//       };
// }
//
// class Sort {
//   bool? empty;
//   bool? sorted;
//   bool? unsorted;
//
//   Sort({
//     this.empty,
//     this.sorted,
//     this.unsorted,
//   });
//
//   factory Sort.fromJson(Map<String, dynamic> json) => Sort(
//         empty: json["empty"],
//         sorted: json["sorted"],
//         unsorted: json["unsorted"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "empty": empty,
//         "sorted": sorted,
//         "unsorted": unsorted,
//       };
// }

class FollowingDetails {
  int? totalElements;
  int? totalPages;
  int? size;
  List<FollowingDataModel>? content;
  int? number;
  Sort? sort;
  int? numberOfElements;
  Pageable? pageable;
  bool? first;
  bool? last;
  bool? empty;

  FollowingDetails({
    this.totalElements,
    this.totalPages,
    this.size,
    this.content,
    this.number,
    this.sort,
    this.numberOfElements,
    this.pageable,
    this.first,
    this.last,
    this.empty,
  });

  factory FollowingDetails.fromJson(Map<String, dynamic> json) =>
      FollowingDetails(
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        size: json["size"],
        content: json["content"] == null
            ? []
            : List<FollowingDataModel>.from(
            json["content"]!.map((x) => FollowingDataModel.fromJson(x))),
        number: json["number"],
        sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
        numberOfElements: json["numberOfElements"],
        pageable: json["pageable"] == null
            ? null
            : Pageable.fromJson(json["pageable"]),
        first: json["first"],
        last: json["last"],
        empty: json["empty"],
      );

  Map<String, dynamic> toJson() => {
    "totalElements": totalElements,
    "totalPages": totalPages,
    "size": size,
    "content": content == null
        ? []
        : List<dynamic>.from(content!.map((x) => x.toJson())),
    "number": number,
    "sort": sort?.toJson(),
    "numberOfElements": numberOfElements,
    "pageable": pageable?.toJson(),
    "first": first,
    "last": last,
    "empty": empty,
  };

  FollowingDetails copyWith({
    int? totalElements,
    int? totalPages,
    int? size,
    List<FollowingDataModel>? content,
    int? number,
    Sort? sort,
    int? numberOfElements,
    Pageable? pageable,
    bool? first,
    bool? last,
    bool? empty,
  }) {
    return FollowingDetails(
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
}

class FollowingDataModel {
  int? id;
  int? followingId;
  String? followingName;
  String? followingUrl;
  DateTime? createdAt;
  bool? following;

  FollowingDataModel({
    this.id,
    this.followingId,
    this.followingName,
    this.followingUrl,
    this.createdAt,
    this.following,
  });

  factory FollowingDataModel.fromJson(Map<String, dynamic> json) =>
      FollowingDataModel(
        id: json["id"],
        followingId: json["followingId"],
        followingName: json["followingName"],
        followingUrl: json["followingUrl"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        following: json["following"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "followingId": followingId,
    "followingName": followingName,
    "followingUrl": followingUrl,
    "createdAt": createdAt?.toIso8601String(),
    "following": following,
  };

  FollowingDataModel copyWith({
    int? id,
    int? followingId,
    String? followingName,
    String? followingUrl,
    DateTime? createdAt,
    bool? following,
  }) {
    return FollowingDataModel(
      id: id ?? this.id,
      followingId: followingId ?? this.followingId,
      followingName: followingName ?? this.followingName,
      followingUrl: followingUrl ?? this.followingUrl,
      createdAt: createdAt ?? this.createdAt,
      following: following ?? this.following,
    );
  }
}

class Pageable {
  int? offset;
  Sort? sort;
  bool? paged;
  int? pageNumber;
  int? pageSize;
  bool? unpaged;

  Pageable({
    this.offset,
    this.sort,
    this.paged,
    this.pageNumber,
    this.pageSize,
    this.unpaged,
  });

  factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
    offset: json["offset"],
    sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
    paged: json["paged"],
    pageNumber: json["pageNumber"],
    pageSize: json["pageSize"],
    unpaged: json["unpaged"],
  );

  Map<String, dynamic> toJson() => {
    "offset": offset,
    "sort": sort?.toJson(),
    "paged": paged,
    "pageNumber": pageNumber,
    "pageSize": pageSize,
    "unpaged": unpaged,
  };

  Pageable copyWith({
    int? offset,
    Sort? sort,
    bool? paged,
    int? pageNumber,
    int? pageSize,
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
}
