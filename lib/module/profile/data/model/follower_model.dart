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
