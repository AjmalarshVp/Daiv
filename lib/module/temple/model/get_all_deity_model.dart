// class DeityModel {
//   List<Deity> deity;
//   Pageable pageable;
//   int totalPages;
//   int totalElements;
//   bool last;
//   int size;
//   int number;
//   Sort sort;
//   int numberOfElements;
//   bool first;
//   bool empty;
//
//   DeityModel({
//     required this.deity,
//     required this.pageable,
//     required this.totalPages,
//     required this.totalElements,
//     required this.last,
//     required this.size,
//     required this.number,
//     required this.sort,
//     required this.numberOfElements,
//     required this.first,
//     required this.empty,
//   });
//
//   factory DeityModel.fromJson(Map<String, dynamic> json) => DeityModel(
//         deity: List<Deity>.from(json["data"].map((x) => Deity.fromJson(x))),
//         pageable: Pageable.fromJson(json["pageable"]),
//         totalPages: json["totalPages"],
//         totalElements: json["totalElements"],
//         last: json["last"],
//         size: json["size"],
//         number: json["number"],
//         sort: Sort.fromJson(json["sort"]),
//         numberOfElements: json["numberOfElements"],
//         first: json["first"],
//         empty: json["empty"],
//       );
//
//   // Map<String, dynamic> toJson() => {
//   //       "content": List<dynamic>.from(deity.map((x) => x.toJson())),
//   //       "pageable": pageable.toJson(),
//   //       "totalPages": totalPages,
//   //       "totalElements": totalElements,
//   //       "last": last,
//   //       "size": size,
//   //       "number": number,
//   //       "sort": sort.toJson(),
//   //       "numberOfElements": numberOfElements,
//   //       "first": first,
//   //       "empty": empty,
//   //     };
// }
//
// class Deity {
//   int id;
//   // String title;
//   String dietyFileUrl;
//   bool userUploaded;
//   String beejMantraUrl;
//   String stotraUrl;
//
//   Deity({
//     required this.id,
//     // required this.title,
//     required this.dietyFileUrl,
//     required this.userUploaded,
//     required this.stotraUrl,
//     required this.beejMantraUrl,
//   });
//
//   factory Deity.fromJson(Map<String, dynamic> json) => Deity(
//         id: json["parentId"],
//         // title: json["title"],
//         dietyFileUrl: json["parentDietyUrl"],
//         userUploaded: json["current"],
//         beejMantraUrl: json["beejMantraUrl"],
//         stotraUrl: json["stotraUrl"],
//       );
//
//   // Map<String, dynamic> toJson() => {
//   //       "id": id,
//   //       // "title": title,
//   //       "dietyFileUrl": dietyFileUrl,
//   //       "userUploaded": userUploaded,
//   //       "beejMantraUrl": beejMantraUrl,
//   //       "stotraUrl": stotraUrl,
//   //     };
// }
//
// class Pageable {
//   int pageNumber;
//   int pageSize;
//   Sort sort;
//   int offset;
//   bool paged;
//   bool unpaged;
//
//   Pageable({
//     required this.pageNumber,
//     required this.pageSize,
//     required this.sort,
//     required this.offset,
//     required this.paged,
//     required this.unpaged,
//   });
//
//   factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
//         pageNumber: json["pageNumber"],
//         pageSize: json["pageSize"],
//         sort: Sort.fromJson(json["sort"]),
//         offset: json["offset"],
//         paged: json["paged"],
//         unpaged: json["unpaged"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "pageNumber": pageNumber,
//         "pageSize": pageSize,
//         "sort": sort.toJson(),
//         "offset": offset,
//         "paged": paged,
//         "unpaged": unpaged,
//       };
// }
//
// class Sort {
//   bool empty;
//   bool sorted;
//   bool unsorted;
//
//   Sort({
//     required this.empty,
//     required this.sorted,
//     required this.unsorted,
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

// To parse this JSON data, do
//
//     final deityModel = deityModelFromJson(jsonString);

import 'dart:convert';

DeityModel deityModelFromJson(String str) =>
    DeityModel.fromJson(json.decode(str));

String deityModelToJson(DeityModel data) => json.encode(data.toJson());

class DeityModel {
  List<Deity> data;
  // int? currentDietyId;

  DeityModel({
    required this.data,
    // required this.currentDietyId,
  });

  factory DeityModel.fromJson(Map<String, dynamic> json) => DeityModel(
        data: List<Deity>.from(json["data"].map((x) => Deity.fromJson(x))),
        // currentDietyId: json["currentDietyId"],
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        // "currentDietyId": currentDietyId,
      };
}

class Deity {
  int parentId;
  String parentDietyUrl;
  String thumbnailUrl;
  List<String> deityData;
  int beejMantraId;
  String beejMantraUrl;
  int stotraId;
  String dietyName;
  String stotraUrl;
  bool current;
  bool alreadySelected;

  Deity({
    required this.parentId,
    required this.parentDietyUrl,
    required this.thumbnailUrl,
    required this.deityData,
    required this.beejMantraId,
    required this.beejMantraUrl,
    required this.stotraId,
    required this.dietyName,
    required this.stotraUrl,
    required this.current,
    required this.alreadySelected,
  });

  factory Deity.fromJson(Map<String, dynamic> json) => Deity(
        parentId: json["parentId"],
        parentDietyUrl: json["parentDietyUrl"],
        thumbnailUrl: json["thumbnailUrl"],
        deityData: List<String>.from(json["deityData"].map((x) => x)),
        beejMantraId: json["beejMantraId"],
        beejMantraUrl: json["beejMantraUrl"],
        stotraId: json["stotraId"],
        dietyName: json["dietyName"],
        stotraUrl: json["stotraUrl"],
        current: json["current"],
        alreadySelected: json["alreadySelected"],
      );

  Map<String, dynamic> toJson() => {
        "parentId": parentId,
        "parentDietyUrl": parentDietyUrl,
        "thumbnailUrl": thumbnailUrl,
        "deityData": List<dynamic>.from(deityData.map((x) => x)),
        "beejMantraId": beejMantraId,
        "beejMantraUrl": beejMantraUrl,
        "stotraId": stotraId,
        "dietyName": dietyName,
        "stotraUrl": stotraUrl,
        "current": current,
        "alreadySelected": alreadySelected,
      };
}
// class Deity {
//   int parentId;
//   String parentDietyUrl;
//   List<String> deityData;
//   int beejMantraId;
//   String beejMantraUrl;
//   int stotraId;
//   String stotraUrl;
//   bool current;
//
//   Deity({
//     required this.parentId,
//     required this.parentDietyUrl,
//     required this.deityData,
//     required this.beejMantraId,
//     required this.beejMantraUrl,
//     required this.stotraId,
//     required this.stotraUrl,
//     required this.current,
//   });
//
//   factory Deity.fromJson(Map<String, dynamic> json) => Deity(
//     parentId: json["parentId"],
//     parentDietyUrl: json["parentDietyUrl"],
//     deityData: List<String>.from(json["deityData"].map((x) => x)),
//     beejMantraId: json["beejMantraId"],
//     beejMantraUrl: json["beejMantraUrl"],
//     stotraId: json["stotraId"],
//     stotraUrl: json["stotraUrl"],
//     current: json["current"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "parentId": parentId,
//     "parentDietyUrl": parentDietyUrl,
//     "deityData": List<dynamic>.from(deityData.map((x) => x)),
//     "beejMantraId": beejMantraId,
//     "beejMantraUrl": beejMantraUrl,
//     "stotraId": stotraId,
//     "stotraUrl": stotraUrl,
//     "current": current,
//   };
// }
