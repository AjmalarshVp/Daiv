// // To parse this JSON data, do
// //
// //     final musicCategoryModel = musicCategoryModelFromJson(jsonString);
//
// import 'dart:convert';
//
// MusicCategoryModel musicCategoryModelFromJson(String str) => MusicCategoryModel.fromJson(json.decode(str));
//
// String musicCategoryModelToJson(MusicCategoryModel data) => json.encode(data.toJson());
//
// class MusicCategoryModel {
//   List<MusicCategory>? musicCategory;
//   Pageable? pageable;
//   int? totalElements;
//   int? totalPages;
//   bool? last;
//   int? size;
//   int? number;
//   Sort? sort;
//   int? numberOfElements;
//   bool? first;
//   bool? empty;
//
//   MusicCategoryModel({
//     this.musicCategory,
//     this.pageable,
//     this.totalElements,
//     this.totalPages,
//     this.last,
//     this.size,
//     this.number,
//     this.sort,
//     this.numberOfElements,
//     this.first,
//     this.empty,
//   });
//
//   factory MusicCategoryModel.fromJson(Map<String, dynamic> json) => MusicCategoryModel(
//     musicCategory: json["MusicCategory"] == null ? [] : List<MusicCategory>.from(json["MusicCategory"]!.map((x) => MusicCategory.fromJson(x))),
//     pageable: json["pageable"] == null ? null : Pageable.fromJson(json["pageable"]),
//     totalElements: json["totalElements"],
//     totalPages: json["totalPages"],
//     last: json["last"],
//     size: json["size"],
//     number: json["number"],
//     sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
//     numberOfElements: json["numberOfElements"],
//     first: json["first"],
//     empty: json["empty"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "MusicCategory": musicCategory == null ? [] : List<dynamic>.from(musicCategory!.map((x) => x.toJson())),
//     "pageable": pageable?.toJson(),
//     "totalElements": totalElements,
//     "totalPages": totalPages,
//     "last": last,
//     "size": size,
//     "number": number,
//     "sort": sort?.toJson(),
//     "numberOfElements": numberOfElements,
//     "first": first,
//     "empty": empty,
//   };
// }
//
// class MusicCategory {
//   int? id;
//   String? name;
//   Image? image;
//   String? languageCode;
//
//   MusicCategory({
//     this.id,
//     this.name,
//     this.image,
//     this.languageCode,
//   });
//
//   factory MusicCategory.fromJson(Map<String, dynamic> json) => MusicCategory(
//     id: json["id"],
//     name: json["name"],
//     image: json["image"] == null ? null : Image.fromJson(json["image"]),
//     languageCode: json["languageCode"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "name": name,
//     "image": image?.toJson(),
//     "languageCode": languageCode,
//   };
// }
//
// class image {
//   String? fileName;
//   String? fileType;
//   String? filePath;
//   int? fileSizeInBytes;
//   String? etag;
//
//   image({
//     this.fileName,
//     this.fileType,
//     this.filePath,
//     this.fileSizeInBytes,
//     this.etag,
//   });
//
//   factory Image.fromJson(Map<String, dynamic> json) => Image(
//     fileName: json["fileName"],
//     fileType: json["fileType"],
//     filePath: json["filePath"],
//     fileSizeInBytes: json["fileSizeInBytes"],
//     etag: json["etag"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "fileName": fileName,
//     "fileType": fileType,
//     "filePath": filePath,
//     "fileSizeInBytes": fileSizeInBytes,
//     "etag": etag,
//   };
// }
//
// class Pageable {
//   int? pageNumber;
//   int? pageSize;
//   Sort? sort;
//   int? offset;
//   bool? unpaged;
//   bool? paged;
//
//   Pageable({
//     this.pageNumber,
//     this.pageSize,
//     this.sort,
//     this.offset,
//     this.unpaged,
//     this.paged,
//   });
//
//   factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
//     pageNumber: json["pageNumber"],
//     pageSize: json["pageSize"],
//     sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
//     offset: json["offset"],
//     unpaged: json["unpaged"],
//     paged: json["paged"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "pageNumber": pageNumber,
//     "pageSize": pageSize,
//     "sort": sort?.toJson(),
//     "offset": offset,
//     "unpaged": unpaged,
//     "paged": paged,
//   };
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
// }

// To parse this JSON data, do
//
//     final musicCategoryModel = musicCategoryModelFromJson(jsonString);

import 'dart:convert';

MusicCategoryModel musicCategoryModelFromJson(String str) =>
    MusicCategoryModel.fromJson(json.decode(str));

String musicCategoryModelToJson(MusicCategoryModel data) =>
    json.encode(data.toJson());

class MusicCategoryModel {
  List<MusicCategory>? musicCategory;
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

  MusicCategoryModel({
    this.musicCategory,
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

  factory MusicCategoryModel.fromJson(Map<String, dynamic> json) =>
      MusicCategoryModel(
        musicCategory: json["content"] == null
            ? []
            : List<MusicCategory>.from(
                json["content"]!.map((x) => MusicCategory.fromJson(x))),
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
        "content": musicCategory == null
            ? []
            : List<dynamic>.from(musicCategory!.map((x) => x.toJson())),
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

class MusicCategory {
  int? id;
  String? name;
  MusicImage? image;
  String? languageCode;

  MusicCategory({
    this.id,
    this.name,
    this.image,
    this.languageCode,
  });

  factory MusicCategory.fromJson(Map<String, dynamic> json) => MusicCategory(
        id: json["id"],
        name: json["name"],
        image:
            json["image"] == null ? null : MusicImage.fromJson(json["image"]),
        languageCode: json["languageCode"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image?.toJson(),
        "languageCode": languageCode,
      };
}

class MusicImage {
  String? fileName;
  String? fileType;
  String? filePath;
  int? fileSizeInBytes;
  String? etag;

  MusicImage({
    this.fileName,
    this.fileType,
    this.filePath,
    this.fileSizeInBytes,
    this.etag,
  });

  factory MusicImage.fromJson(Map<String, dynamic> json) => MusicImage(
        fileName: json["fileName"],
        fileType: json["fileType"],
        filePath: json["filePath"],
        fileSizeInBytes: json["fileSizeInBytes"],
        etag: json["etag"],
      );

  Map<String, dynamic> toJson() => {
        "fileName": fileName,
        "fileType": fileType,
        "filePath": filePath,
        "fileSizeInBytes": fileSizeInBytes,
        "etag": etag,
      };
}

class Pageable {
  int? pageNumber;
  int? pageSize;
  Sort? sort;
  int? offset;
  bool? unpaged;
  bool? paged;

  Pageable({
    this.pageNumber,
    this.pageSize,
    this.sort,
    this.offset,
    this.unpaged,
    this.paged,
  });

  factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
        offset: json["offset"],
        unpaged: json["unpaged"],
        paged: json["paged"],
      );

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
