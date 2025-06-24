// class ProductListModel {
//   final List<ProductOverview> response;
//   final int? pageNumber;
//   final int pageSize;
//   final int totalElements;
//   final int totalPages;
//   final bool lastPage;
//
//   ProductListModel({
//     required this.response,
//     required this.pageNumber,
//     required this.pageSize,
//     required this.totalElements,
//     required this.totalPages,
//     required this.lastPage,
//   });
//
//   factory ProductListModel.fromJson(Map<String, dynamic> json) =>
//       ProductListModel(
//         response: List<ProductOverview>.from(
//             json["content"].map((x) => ProductOverview.fromJson(x))),
//         pageNumber: json["pageNumber"],
//         pageSize: json["pageSize"],
//         totalElements: json["totalElements"],
//         totalPages: json["totalPages"],
//         lastPage: json["lastPage"],
//       );
// }
//
// class ProductOverview {
//   final int productId;
//   final String productName;
//   final String imageUrl;
//   final num mrp;
//   final num sellingPrice;
//   // final num rating;
//   // final int ratingCount;
//   // final bool inStock;
//   final bool favourite;
//
//   ProductOverview({
//     required this.productId,
//     required this.productName,
//     required this.imageUrl,
//     required this.mrp,
//     required this.sellingPrice,
//     // required this.rating,
//     // required this.ratingCount,
//     // required this.inStock,
//     required this.favourite,
//   });
//
//   factory ProductOverview.fromJson(Map<String, dynamic> json) =>
//       ProductOverview(
//         productId: json["id"],
//         productName: json["name"],
//         imageUrl: json["imageUrl"],
//         mrp: json["mrp"],
//         sellingPrice: json["sellingPrice"],
//         // rating: json["rating"],
//         // ratingCount: json["ratingCount"],
//         // inStock: json["inStock"],
//         favourite: json["favourite"],
//       );
// }

// To parse this JSON data, do
//
//     final productListModel = productListModelFromJson(jsonString);

import 'dart:convert';

ProductListModel productListModelFromJson(String str) =>
    ProductListModel.fromJson(json.decode(str));

String productListModelToJson(ProductListModel data) =>
    json.encode(data.toJson());

class ProductListModel {
  final List<ProductOverview>? content;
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

  ProductListModel({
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

  factory ProductListModel.fromJson(Map<String, dynamic> json) =>
      ProductListModel(
        content: json["content"] == null
            ? []
            : List<ProductOverview>.from(
                json["content"]!.map((x) => ProductOverview.fromJson(x))),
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
        // "content": content == null ? [] : List<dynamic>.from(content!.map((x) => x.toJson())),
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

class ProductOverview {
  final int productId;
  final String productName;
  final String imageUrl;
  final num mrp;
  final num sellingPrice;
  final num? rating;
  final int? ratingCount;
  final bool addedToCart;
  final bool favourite;
  final String productType;
  final int? numberOfItemsInCart;
  final int? totalStock;

  ProductOverview({
    required this.productId,
    required this.productName,
    required this.imageUrl,
    required this.mrp,
    required this.sellingPrice,
    this.rating,
    this.ratingCount,
    required this.addedToCart,
    required this.favourite,
    required this.productType,
    required this.numberOfItemsInCart,
    this.totalStock,
  });

  factory ProductOverview.fromJson(Map<String, dynamic> json) =>
      ProductOverview(
        productId: json["id"],
        productName: json["name"],
        imageUrl: json["imageUrl"],
        mrp: json["mrp"],
        sellingPrice: json["sellingPrice"],
        rating: json["averageRating"],
        ratingCount: json["numberOfRatings"],
        addedToCart: json["addedToCart"],
        favourite: json["favourite"],
        productType: json["productType"],
        numberOfItemsInCart: json["numberOfItemsInCart"],
        totalStock: json["totalStock"],
      );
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
