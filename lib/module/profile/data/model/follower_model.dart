// // // To parse this JSON data, do
// // //
// // //     final followerDetails = followerDetailsFromJson(jsonString);
// //
// // import 'dart:convert';
// //
// // FollowerDetails followerDetailsFromJson(String str) =>
// //     FollowerDetails.fromJson(json.decode(str));
// //
// // String followerDetailsToJson(FollowerDetails data) =>
// //     json.encode(data.toJson());
// //
// // class FollowerDetails {
// //   int? totalElements;
// //   int? totalPages;
// //   int? size;
// //   List<FollowerDataModel>? content;
// //   int? number;
// //   Sort? sort;
// //   int? numberOfElements;
// //   Pageable? pageable;
// //   bool? first;
// //   bool? last;
// //   bool? empty;
// //
// //   FollowerDetails({
// //     this.totalElements,
// //     this.totalPages,
// //     this.size,
// //     this.content,
// //     this.number,
// //     this.sort,
// //     this.numberOfElements,
// //     this.pageable,
// //     this.first,
// //     this.last,
// //     this.empty,
// //   });
// //
// //   factory FollowerDetails.fromJson(Map<String, dynamic> json) =>
// //       FollowerDetails(
// //         totalElements: json["totalElements"],
// //         totalPages: json["totalPages"],
// //         size: json["size"],
// //         content: json["content"] == null
// //             ? []
// //             : List<FollowerDataModel>.from(
// //                 json["content"]!.map((x) => FollowerDataModel.fromJson(x))),
// //         number: json["number"],
// //         sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
// //         numberOfElements: json["numberOfElements"],
// //         pageable: json["pageable"] == null
// //             ? null
// //             : Pageable.fromJson(json["pageable"]),
// //         first: json["first"],
// //         last: json["last"],
// //         empty: json["empty"],
// //       );
// //
// //   Map<String, dynamic> toJson() => {
// //         "totalElements": totalElements,
// //         "totalPages": totalPages,
// //         "size": size,
// //         "content": content == null
// //             ? []
// //             : List<dynamic>.from(content!.map((x) => x.toJson())),
// //         "number": number,
// //         "sort": sort?.toJson(),
// //         "numberOfElements": numberOfElements,
// //         "pageable": pageable?.toJson(),
// //         "first": first,
// //         "last": last,
// //         "empty": empty,
// //       };
// // }
// //
// // class FollowerDataModel {
// //   int? id;
// //   int? followerId;
// //   String? followerName;
// //   String? followerUrl;
// //   DateTime? createdAt;
// //   bool? following;
// //
// //   FollowerDataModel({
// //     this.id,
// //     this.followerId,
// //     this.followerName,
// //     this.followerUrl,
// //     this.createdAt,
// //     this.following,
// //   });
// //
// //   factory FollowerDataModel.fromJson(Map<String, dynamic> json) =>
// //       FollowerDataModel(
// //         id: json["id"],
// //         followerId: json["followerId"],
// //         followerName: json["followerName"],
// //         followerUrl: json["followerUrl"],
// //         createdAt: json["createdAt"] == null
// //             ? null
// //             : DateTime.parse(json["createdAt"]),
// //         following: json["following"],
// //       );
// //
// //   Map<String, dynamic> toJson() => {
// //         "id": id,
// //         "followerId": followerId,
// //         "followerName": followerName,
// //         "followerUrl": followerUrl,
// //         "createdAt": createdAt?.toIso8601String(),
// //         "following": following,
// //       };
// // }
// //
// // class Pageable {
// //   int? offset;
// //   Sort? sort;
// //   bool? paged;
// //   int? pageNumber;
// //   int? pageSize;
// //   bool? unpaged;
// //
// //   Pageable({
// //     this.offset,
// //     this.sort,
// //     this.paged,
// //     this.pageNumber,
// //     this.pageSize,
// //     this.unpaged,
// //   });
// //
// //   factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
// //         offset: json["offset"],
// //         sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
// //         paged: json["paged"],
// //         pageNumber: json["pageNumber"],
// //         pageSize: json["pageSize"],
// //         unpaged: json["unpaged"],
// //       );
// //
// //   Map<String, dynamic> toJson() => {
// //         "offset": offset,
// //         "sort": sort?.toJson(),
// //         "paged": paged,
// //         "pageNumber": pageNumber,
// //         "pageSize": pageSize,
// //         "unpaged": unpaged,
// //       };
// // }
// //
// // class Sort {
// //   bool? empty;
// //   bool? sorted;
// //   bool? unsorted;
// //
// //   Sort({
// //     this.empty,
// //     this.sorted,
// //     this.unsorted,
// //   });
// //
// //   factory Sort.fromJson(Map<String, dynamic> json) => Sort(
// //         empty: json["empty"],
// //         sorted: json["sorted"],
// //         unsorted: json["unsorted"],
// //       );
// //
// //   Map<String, dynamic> toJson() => {
// //         "empty": empty,
// //         "sorted": sorted,
// //         "unsorted": unsorted,
// //       };
// // }
// class FollowerDetails {
//   int? totalElements;
//   int? totalPages;
//   int? size;
//   List<FollowerDataModel>? content;
//   int? number;
//   Sort? sort;
//   int? numberOfElements;
//   Pageable? pageable;
//   bool? first;
//   bool? last;
//   bool? empty;
//
//   FollowerDetails({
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
//   factory FollowerDetails.fromJson(Map<String, dynamic> json) =>
//       FollowerDetails(
//         totalElements: json["totalElements"],
//         totalPages: json["totalPages"],
//         size: json["size"],
//         content: json["content"] == null
//             ? []
//             : List<FollowerDataModel>.from(
//             json["content"]!.map((x) => FollowerDataModel.fromJson(x))),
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
//     "totalElements": totalElements,
//     "totalPages": totalPages,
//     "size": size,
//     "content": content == null
//         ? []
//         : List<dynamic>.from(content!.map((x) => x.toJson())),
//     "number": number,
//     "sort": sort?.toJson(),
//     "numberOfElements": numberOfElements,
//     "pageable": pageable?.toJson(),
//     "first": first,
//     "last": last,
//     "empty": empty,
//   };
//
//   FollowerDetails copyWith({
//     int? totalElements,
//     int? totalPages,
//     int? size,
//     List<FollowerDataModel>? content,
//     int? number,
//     Sort? sort,
//     int? numberOfElements,
//     Pageable? pageable,
//     bool? first,
//     bool? last,
//     bool? empty,
//   }) {
//     return FollowerDetails(
//       totalElements: totalElements ?? this.totalElements,
//       totalPages: totalPages ?? this.totalPages,
//       size: size ?? this.size,
//       content: content ?? this.content,
//       number: number ?? this.number,
//       sort: sort ?? this.sort,
//       numberOfElements: numberOfElements ?? this.numberOfElements,
//       pageable: pageable ?? this.pageable,
//       first: first ?? this.first,
//       last: last ?? this.last,
//       empty: empty ?? this.empty,
//     );
//   }
// }
//
// class FollowerDataModel {
//   int? id;
//   int? followerId;
//   String? followerName;
//   String? followerUrl;
//   DateTime? createdAt;
//   bool? following;
//
//   FollowerDataModel({
//     this.id,
//     this.followerId,
//     this.followerName,
//     this.followerUrl,
//     this.createdAt,
//     this.following,
//   });
//
//   factory FollowerDataModel.fromJson(Map<String, dynamic> json) =>
//       FollowerDataModel(
//         id: json["id"],
//         followerId: json["followerId"],
//         followerName: json["followerName"],
//         followerUrl: json["followerUrl"],
//         createdAt: json["createdAt"] == null
//             ? null
//             : DateTime.parse(json["createdAt"]),
//         following: json["following"],
//       );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "followerId": followerId,
//     "followerName": followerName,
//     "followerUrl": followerUrl,
//     "createdAt": createdAt?.toIso8601String(),
//     "following": following,
//   };
//
//   FollowerDataModel copyWith({
//     int? id,
//     int? followerId,
//     String? followerName,
//     String? followerUrl,
//     DateTime? createdAt,
//     bool? following,
//   }) {
//     return FollowerDataModel(
//       id: id ?? this.id,
//       followerId: followerId ?? this.followerId,
//       followerName: followerName ?? this.followerName,
//       followerUrl: followerUrl ?? this.followerUrl,
//       createdAt: createdAt ?? this.createdAt,
//       following: following ?? this.following,
//     );
//   }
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
//     offset: json["offset"],
//     sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
//     paged: json["paged"],
//     pageNumber: json["pageNumber"],
//     pageSize: json["pageSize"],
//     unpaged: json["unpaged"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "offset": offset,
//     "sort": sort?.toJson(),
//     "paged": paged,
//     "pageNumber": pageNumber,
//     "pageSize": pageSize,
//     "unpaged": unpaged,
//   };
//
//   Pageable copyWith({
//     int? offset,
//     Sort? sort,
//     bool? paged,
//     int? pageNumber,
//     int? pageSize,
//     bool? unpaged,
//   }) {
//     return Pageable(
//       offset: offset ?? this.offset,
//       sort: sort ?? this.sort,
//       paged: paged ?? this.paged,
//       pageNumber: pageNumber ?? this.pageNumber,
//       pageSize: pageSize ?? this.pageSize,
//       unpaged: unpaged ?? this.unpaged,
//     );
//   }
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
//     empty: json["empty"],
//     sorted: json["sorted"],
//     unsorted: json["unsorted"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "empty": empty,
//     "sorted": sorted,
//     "unsorted": unsorted,
//   };
//
//   Sort copyWith({
//     bool? empty,
//     bool? sorted,
//     bool? unsorted,
//   }) {
//     return Sort(
//       empty: empty ?? this.empty,
//       sorted: sorted ?? this.sorted,
//       unsorted: unsorted ?? this.unsorted,
//     );
//   }
// }
// To parse this JSON data, do
//
//     final followerDetails = followerDetailsFromJson(jsonString);

import 'dart:convert';

FollowerDetails followerDetailsFromJson(String str) =>
    FollowerDetails.fromJson(json.decode(str));

String followerDetailsToJson(FollowerDetails data) =>
    json.encode(data.toJson());

class FollowerDetails {
  int? totalElements;
  int? totalPages;
  int? size;
  List<FollowerDataModel>? content;
  int? number;
  Sort? sort;
  int? numberOfElements;
  Pageable? pageable;
  bool? first;
  bool? last;
  bool? empty;

  FollowerDetails({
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

  FollowerDetails copyWith({
    int? totalElements,
    int? totalPages,
    int? size,
    List<FollowerDataModel>? content,
    int? number,
    Sort? sort,
    int? numberOfElements,
    Pageable? pageable,
    bool? first,
    bool? last,
    bool? empty,
  }) =>
      FollowerDetails(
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

  factory FollowerDetails.fromJson(Map<String, dynamic> json) =>
      FollowerDetails(
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        size: json["size"],
        content: json["content"] == null
            ? []
            : List<FollowerDataModel>.from(
                json["content"]!.map((x) => FollowerDataModel.fromJson(x))),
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
}

class FollowerDataModel {
  int? id;
  int? followerId;
  String? followerName;
  String? followerUrl;
  DateTime? createdAt;
  bool? following;

  FollowerDataModel({
    this.id,
    this.followerId,
    this.followerName,
    this.followerUrl,
    this.createdAt,
    this.following,
  });

  FollowerDataModel copyWith({
    int? id,
    int? followerId,
    String? followerName,
    String? followerUrl,
    DateTime? createdAt,
    bool? following,
  }) =>
      FollowerDataModel(
        id: id ?? this.id,
        followerId: followerId ?? this.followerId,
        followerName: followerName ?? this.followerName,
        followerUrl: followerUrl ?? this.followerUrl,
        createdAt: createdAt ?? this.createdAt,
        following: following ?? this.following,
      );

  factory FollowerDataModel.fromJson(Map<String, dynamic> json) =>
      FollowerDataModel(
        id: json["id"],
        followerId: json["followerId"],
        followerName: json["followerName"],
        followerUrl: json["followerUrl"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        following: json["following"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "followerId": followerId,
        "followerName": followerName,
        "followerUrl": followerUrl,
        "createdAt": createdAt?.toIso8601String(),
        "following": following,
      };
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

  Pageable copyWith({
    int? offset,
    Sort? sort,
    bool? paged,
    int? pageNumber,
    int? pageSize,
    bool? unpaged,
  }) =>
      Pageable(
        offset: offset ?? this.offset,
        sort: sort ?? this.sort,
        paged: paged ?? this.paged,
        pageNumber: pageNumber ?? this.pageNumber,
        pageSize: pageSize ?? this.pageSize,
        unpaged: unpaged ?? this.unpaged,
      );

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

  Sort copyWith({
    bool? empty,
    bool? sorted,
    bool? unsorted,
  }) =>
      Sort(
        empty: empty ?? this.empty,
        sorted: sorted ?? this.sorted,
        unsorted: unsorted ?? this.unsorted,
      );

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
