// class SevaModel {
//   SevaModel({
//     required this.content,
//     required this.pageable,
//     required this.totalElements,
//     required this.totalPages,
//     required this.last,
//     required this.size,
//     required this.number,
//     required this.sort,
//     required this.numberOfElements,
//     required this.first,
//     required this.empty,
//   });
//
//   final List<Content> content;
//   final Pageable? pageable;
//   final num? totalElements;
//   final num? totalPages;
//   final bool? last;
//   final num? size;
//   final num? number;
//   final Sort? sort;
//   final num? numberOfElements;
//   final bool? first;
//   final bool? empty;
//
//   SevaModel copyWith({
//     List<Content>? content,
//     Pageable? pageable,
//     num? totalElements,
//     num? totalPages,
//     bool? last,
//     num? size,
//     num? number,
//     Sort? sort,
//     num? numberOfElements,
//     bool? first,
//     bool? empty,
//   }) {
//     return SevaModel(
//       content: content ?? this.content,
//       pageable: pageable ?? this.pageable,
//       totalElements: totalElements ?? this.totalElements,
//       totalPages: totalPages ?? this.totalPages,
//       last: last ?? this.last,
//       size: size ?? this.size,
//       number: number ?? this.number,
//       sort: sort ?? this.sort,
//       numberOfElements: numberOfElements ?? this.numberOfElements,
//       first: first ?? this.first,
//       empty: empty ?? this.empty,
//     );
//   }
//
//   factory SevaModel.fromJson(Map<String, dynamic> json){
//     return SevaModel(
//       content: json["content"] == null ? [] : List<Content>.from(json["content"]!.map((x) => Content.fromJson(x))),
//       pageable: json["pageable"] == null ? null : Pageable.fromJson(json["pageable"]),
//       totalElements: json["totalElements"],
//       totalPages: json["totalPages"],
//       last: json["last"],
//       size: json["size"],
//       number: json["number"],
//       sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
//       numberOfElements: json["numberOfElements"],
//       first: json["first"],
//       empty: json["empty"],
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     "content": content.map((x) => x?.toJson()).toList(),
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
//
// }
//
// class Content {
//   Content({
//     required this.itemId,
//     required this.itemName,
//     required this.description,
//     required this.price,
//     required this.thumbnailUrl,
//     required this.itemType,
//   });
//
//   final num? itemId;
//   final String? itemName;
//   final dynamic description;
//   final num? price;
//   final String? thumbnailUrl;
//   final String? itemType;
//
//   Content copyWith({
//     num? itemId,
//     String? itemName,
//     dynamic? description,
//     num? price,
//     String? thumbnailUrl,
//     String? itemType,
//   }) {
//     return Content(
//       itemId: itemId ?? this.itemId,
//       itemName: itemName ?? this.itemName,
//       description: description ?? this.description,
//       price: price ?? this.price,
//       thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
//       itemType: itemType ?? this.itemType,
//     );
//   }
//
//   factory Content.fromJson(Map<String, dynamic> json){
//     return Content(
//       itemId: json["itemId"],
//       itemName: json["itemName"],
//       description: json["description"],
//       price: json["price"],
//       thumbnailUrl: json["thumbnailUrl"],
//       itemType: json["itemType"],
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     "itemId": itemId,
//     "itemName": itemName,
//     "description": description,
//     "price": price,
//     "thumbnailUrl": thumbnailUrl,
//     "itemType": itemType,
//   };
//
// }
//
// class Pageable {
//   Pageable({
//     required this.pageNumber,
//     required this.pageSize,
//     required this.sort,
//     required this.offset,
//     required this.paged,
//     required this.unpaged,
//   });
//
//   final num? pageNumber;
//   final num? pageSize;
//   final Sort? sort;
//   final num? offset;
//   final bool? paged;
//   final bool? unpaged;
//
//   Pageable copyWith({
//     num? pageNumber,
//     num? pageSize,
//     Sort? sort,
//     num? offset,
//     bool? paged,
//     bool? unpaged,
//   }) {
//     return Pageable(
//       pageNumber: pageNumber ?? this.pageNumber,
//       pageSize: pageSize ?? this.pageSize,
//       sort: sort ?? this.sort,
//       offset: offset ?? this.offset,
//       paged: paged ?? this.paged,
//       unpaged: unpaged ?? this.unpaged,
//     );
//   }
//
//   factory Pageable.fromJson(Map<String, dynamic> json){
//     return Pageable(
//       pageNumber: json["pageNumber"],
//       pageSize: json["pageSize"],
//       sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
//       offset: json["offset"],
//       paged: json["paged"],
//       unpaged: json["unpaged"],
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     "pageNumber": pageNumber,
//     "pageSize": pageSize,
//     "sort": sort?.toJson(),
//     "offset": offset,
//     "paged": paged,
//     "unpaged": unpaged,
//   };
//
// }
//
// class Sort {
//   Sort({
//     required this.empty,
//     required this.sorted,
//     required this.unsorted,
//   });
//
//   final bool? empty;
//   final bool? sorted;
//   final bool? unsorted;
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
//
//   factory Sort.fromJson(Map<String, dynamic> json){
//     return Sort(
//       empty: json["empty"],
//       sorted: json["sorted"],
//       unsorted: json["unsorted"],
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     "empty": empty,
//     "sorted": sorted,
//     "unsorted": unsorted,
//   };
//
// }
//
//
