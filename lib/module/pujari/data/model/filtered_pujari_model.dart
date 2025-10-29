// class FilteredPujariModel {
//   List<PujariContent> content;
//   Pageable pageable;
//   int totalElements;
//   int totalPages;
//   bool last;
//   int size;
//   int number;
//   Sort sort;
//   int numberOfElements;
//   bool first;
//   bool empty;
//
//   FilteredPujariModel({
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
//   factory FilteredPujariModel.fromJson(Map<String, dynamic> json) =>
//       FilteredPujariModel(
//         content: List<PujariContent>.from(
//             json["content"].map((x) => PujariContent.fromJson(x))),
//         pageable: Pageable.fromJson(json["pageable"]),
//         totalElements: json["totalElements"],
//         totalPages: json["totalPages"],
//         last: json["last"],
//         size: json["size"],
//         number: json["number"],
//         sort: Sort.fromJson(json["sort"]),
//         numberOfElements: json["numberOfElements"],
//         first: json["first"],
//         empty: json["empty"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "content": List<dynamic>.from(content.map((x) => x.toJson())),
//         "pageable": pageable.toJson(),
//         "totalElements": totalElements,
//         "totalPages": totalPages,
//         "last": last,
//         "size": size,
//         "number": number,
//         "sort": sort.toJson(),
//         "numberOfElements": numberOfElements,
//         "first": first,
//         "empty": empty,
//       };
// }
//
// class PujariContent {
//   int id;
//   String purohitName;
//   String profilePictureUrl;
//   String city;
//   int avgRating;
//   int raingCount;
//   String experience;
//   bool favourite;
//
//   PujariContent({
//     required this.id,
//     required this.purohitName,
//     required this.profilePictureUrl,
//     required this.city,
//     required this.avgRating,
//     required this.raingCount,
//     required this.experience,
//     required this.favourite,
//   });
//
//   factory PujariContent.fromJson(Map<String, dynamic> json) => PujariContent(
//         id: json["id"],
//         purohitName: json["purohitName"],
//         profilePictureUrl: json["profilePictureUrl"] ?? '',
//         city: json["city"],
//         avgRating: json["avgRating"],
//         raingCount: json["raingCount"],
//         experience: json["experience"] ?? '',
//         favourite: json["favourite"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "purohitName": purohitName,
//         "profilePictureUrl": profilePictureUrl,
//         "city": city,
//         "avgRating": avgRating,
//         "raingCount": raingCount,
//         "experience": experience,
//         "favourite": favourite,
//       };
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
//     final filteredPujariModel = filteredPujariModelFromJson(jsonString);
//
// import 'dart:convert';
//
// FilteredPujariModel filteredPujariModelFromJson(String str) =>
//     FilteredPujariModel.fromJson(json.decode(str));
//
// String filteredPujariModelToJson(FilteredPujariModel data) =>
//     json.encode(data.toJson());
//
// class FilteredPujariModel {
//   final List<PujariContent>? content;
//   final Pageable? pageable;
//   final int? totalElements;
//   final int? totalPages;
//   final bool? last;
//   final int? size;
//   final int? number;
//   final Sort? sort;
//   final int? numberOfElements;
//   final bool? first;
//   final bool? empty;
//
//   FilteredPujariModel({
//     this.content,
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
//   factory FilteredPujariModel.fromJson(Map<String, dynamic> json) =>
//       FilteredPujariModel(
//         content: json["content"] == null
//             ? []
//             : List<PujariContent>.from(
//                 json["content"]!.map((x) => PujariContent.fromJson(x))),
//         pageable: json["pageable"] == null
//             ? null
//             : Pageable.fromJson(json["pageable"]),
//         totalElements: json["totalElements"],
//         totalPages: json["totalPages"],
//         last: json["last"],
//         size: json["size"],
//         number: json["number"],
//         sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
//         numberOfElements: json["numberOfElements"],
//         first: json["first"],
//         empty: json["empty"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "content": content == null
//             ? []
//             : List<dynamic>.from(content!.map((x) => x.toJson())),
//         "pageable": pageable?.toJson(),
//         "totalElements": totalElements,
//         "totalPages": totalPages,
//         "last": last,
//         "size": size,
//         "number": number,
//         "sort": sort?.toJson(),
//         "numberOfElements": numberOfElements,
//         "first": first,
//         "empty": empty,
//       };
// }
//
// class PujariContent {
//   final int? id;
//   final String? purohitName;
//   final String? aboutYourself;
//   final String? profilePictureUrl;
//   final String? city;
//   final int? avgRating;
//   final int? raingCount;
//   final String? experience;
//   final List<String>? languages;
//   final List<String>? rituals;
//   final List<String>? pujaOfferings;
//   final List<Lineage>? lineages;
//   final String? profilePicture;
//   final List<String>? pujaPictures;
//   final List<String>? pujaVideos;
//   final String? phoneNumber;
//   final dynamic withSamagriPrice;
//   final dynamic withoutSamagriPrice;
//   final bool? favourite;
//
//   PujariContent({
//     this.id,
//     this.purohitName,
//     this.aboutYourself,
//     this.profilePictureUrl,
//     this.city,
//     this.avgRating,
//     this.raingCount,
//     this.experience,
//     this.languages,
//     this.rituals,
//     this.pujaOfferings,
//     this.lineages,
//     this.profilePicture,
//     this.pujaPictures,
//     this.pujaVideos,
//     this.phoneNumber,
//     this.withSamagriPrice,
//     this.withoutSamagriPrice,
//     this.favourite,
//   });
//
//   factory PujariContent.fromJson(Map<String, dynamic> json) => PujariContent(
//         id: json["id"],
//         purohitName: json["purohitName"],
//         aboutYourself: json["aboutYourself"],
//         profilePictureUrl: json["profilePictureUrl"],
//         city: json["city"],
//         avgRating: json["avgRating"],
//         raingCount: json["raingCount"],
//         experience: json["experience"],
//         languages: json["languages"] == null
//             ? []
//             : List<String>.from(json["languages"]!.map((x) => x)),
//         rituals: json["rituals"] == null
//             ? []
//             : List<String>.from(
//                 List<String>.from(json["languages"]!.map((x) => x))),
//         pujaOfferings: json["pujaOfferings"] == null
//             ? []
//             : List<String>.from(json["pujaOfferings"]!.map((x) => x)),
//         lineages: json["lineages"] == null
//             ? []
//             : List<Lineage>.from(
//                 json["lineages"]!.map((x) => Lineage.fromJson(x))),
//         profilePicture: json["profilePicture"],
//         pujaPictures: json["pujaPictures"] == null
//             ? []
//             : List<String>.from(json["pujaPictures"]!.map((x) => x)),
//         pujaVideos: json["pujaVideos"] == null
//             ? []
//             : List<String>.from(json["pujaVideos"]!.map((x) => x)),
//         phoneNumber: json["phoneNumber"],
//         withSamagriPrice: json["withSamagriPrice"],
//         withoutSamagriPrice: json["withoutSamagriPrice"],
//         favourite: json["favourite"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "purohitName": purohitName,
//         "aboutYourself": aboutYourself,
//         "profilePictureUrl": profilePictureUrl,
//         "city": city,
//         "avgRating": avgRating,
//         "raingCount": raingCount,
//         "experience": experience,
//         "languages": languages == null
//             ? []
//             : List<dynamic>.from(languages!.map((x) => x)),
//         "rituals": rituals == null
//             ? []
//             : List<dynamic>.from(rituals!.map((x) => ritualValues.reverse[x])),
//         "pujaOfferings": pujaOfferings == null
//             ? []
//             : List<dynamic>.from(pujaOfferings!.map((x) => x)),
//         "lineages": lineages == null
//             ? []
//             : List<dynamic>.from(lineages!.map((x) => x.toJson())),
//         "profilePicture": profilePicture,
//         "pujaPictures": pujaPictures == null
//             ? []
//             : List<dynamic>.from(pujaPictures!.map((x) => x)),
//         "pujaVideos": pujaVideos == null
//             ? []
//             : List<dynamic>.from(pujaVideos!.map((x) => x)),
//         "phoneNumber": phoneNumber,
//         "withSamagriPrice": withSamagriPrice,
//         "withoutSamagriPrice": withoutSamagriPrice,
//         "favourite": favourite,
//       };
// }
//
// class Lineage {
//   final String? lineAgeOrTradition;
//
//   Lineage({
//     this.lineAgeOrTradition,
//   });
//
//   factory Lineage.fromJson(Map<String, dynamic> json) => Lineage(
//         lineAgeOrTradition: json["lineAgeORTradition"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "lineAgeORTradition": lineAgeOrTradition,
//       };
// }
//
// enum Ritual { HAVAN, LIFE_EVENT, SHRADDHA, SPECIAL_PUJA }
//
// final ritualValues = EnumValues({
//   "HAVAN": Ritual.HAVAN,
//   "LIFE_EVENT": Ritual.LIFE_EVENT,
//   "SHRADDHA": Ritual.SHRADDHA,
//   "SPECIAL_PUJA": Ritual.SPECIAL_PUJA
// });
//
// class Pageable {
//   final int? pageNumber;
//   final int? pageSize;
//   final Sort? sort;
//   final int? offset;
//   final bool? paged;
//   final bool? unpaged;
//
//   Pageable({
//     this.pageNumber,
//     this.pageSize,
//     this.sort,
//     this.offset,
//     this.paged,
//     this.unpaged,
//   });
//
//   factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
//         pageNumber: json["pageNumber"],
//         pageSize: json["pageSize"],
//         sort: json["sort"] == null ? null : Sort.fromJson(json["sort"]),
//         offset: json["offset"],
//         paged: json["paged"],
//         unpaged: json["unpaged"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "pageNumber": pageNumber,
//         "pageSize": pageSize,
//         "sort": sort?.toJson(),
//         "offset": offset,
//         "paged": paged,
//         "unpaged": unpaged,
//       };
// }
//
// class Sort {
//   final bool? empty;
//   final bool? sorted;
//   final bool? unsorted;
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
//
// class EnumValues<T> {
//   Map<String, T> map;
//   late Map<T, String> reverseMap;
//
//   EnumValues(this.map);
//
//   Map<T, String> get reverse {
//     reverseMap = map.map((k, v) => MapEntry(v, k));
//     return reverseMap;
//   }
// }

import 'dart:convert';

FilteredPujariModel filteredPujariModelFromJson(String str) =>
    FilteredPujariModel.fromJson(json.decode(str));

String filteredPujariModelToJson(FilteredPujariModel data) =>
    json.encode(data.toJson());

class FilteredPujariModel {
  final List<PujariContent>? content;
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

  FilteredPujariModel({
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

  factory FilteredPujariModel.fromJson(Map<String, dynamic> json) =>
      FilteredPujariModel(
        content: json["content"] == null
            ? []
            : List<PujariContent>.from(
            json["content"].map((x) => PujariContent.fromJson(x))),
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
class PujariContent {
  final int? id;
  final String? purohitName;
  final String? aboutYourself;
  final String? profilePictureUrl;
  final String? city;
  final int? avgRating;
  final int? raingCount;
  final String? experience;
  final List<String>? languages;
  final List<String>? rituals;
  final List<String>? pujaOfferings;
  final List<Lineage>? lineages;
  final String? profilePicture;
  final List<String>? pujaPictures;
  final List<String>? pujaVideos;
  final String? phoneNumber;
  final dynamic withSamagriPrice;
  final dynamic withoutSamagriPrice;
  final bool? favourite;

  PujariContent({
    this.id,
    this.purohitName,
    this.aboutYourself,
    this.profilePictureUrl,
    this.city,
    this.avgRating,
    this.raingCount,
    this.experience,
    this.languages,
    this.rituals,
    this.pujaOfferings,
    this.lineages,
    this.profilePicture,
    this.pujaPictures,
    this.pujaVideos,
    this.phoneNumber,
    this.withSamagriPrice,
    this.withoutSamagriPrice,
    this.favourite,
  });

  factory PujariContent.fromJson(Map<String, dynamic> json) => PujariContent(
    id: json["id"],
    purohitName: json["purohitName"],
    aboutYourself: json["aboutYourself"],
    profilePictureUrl: json["profilePictureUrl"],
    city: json["city"],
    avgRating: json["avgRating"],
    raingCount: json["raingCount"],
    experience: json["experience"],
    languages: json["languages"] == null
        ? []
        : List<String>.from(json["languages"].map((x) => x)),
    rituals: json["rituals"] == null
        ? []
        : List<String>.from(json["rituals"].map((x) => x)),
    pujaOfferings: json["pujaOfferings"] == null
        ? []
        : List<String>.from(json["pujaOfferings"].map((x) => x)),
    lineages: json["lineages"] == null
        ? []
        : List<Lineage>.from(
        json["lineages"].map((x) => Lineage.fromJson(x))),
    profilePicture: json["profilePicture"],
    pujaPictures: json["pujaPictures"] == null
        ? []
        : List<String>.from(json["pujaPictures"].map((x) => x)),
    pujaVideos: json["pujaVideos"] == null
        ? []
        : List<String>.from(json["pujaVideos"].map((x) => x)),
    phoneNumber: json["phoneNumber"],
    withSamagriPrice: json["withSamagriPrice"],
    withoutSamagriPrice: json["withoutSamagriPrice"],
    favourite: json["favourite"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "purohitName": purohitName,
    "aboutYourself": aboutYourself,
    "profilePictureUrl": profilePictureUrl,
    "city": city,
    "avgRating": avgRating,
    "raingCount": raingCount,
    "experience": experience,
    "languages": languages ?? [],
    "rituals": rituals ?? [],
    "pujaOfferings": pujaOfferings ?? [],
    "lineages": lineages == null
        ? []
        : List<dynamic>.from(lineages!.map((x) => x.toJson())),
    "profilePicture": profilePicture,
    "pujaPictures": pujaPictures ?? [],
    "pujaVideos": pujaVideos ?? [],
    "phoneNumber": phoneNumber,
    "withSamagriPrice": withSamagriPrice,
    "withoutSamagriPrice": withoutSamagriPrice,
    "favourite": favourite,
  };

  PujariContent copyWith({
    int? id,
    String? purohitName,
    String? aboutYourself,
    String? profilePictureUrl,
    String? city,
    int? avgRating,
    int? raingCount,
    String? experience,
    List<String>? languages,
    List<String>? rituals,
    List<String>? pujaOfferings,
    List<Lineage>? lineages,
    String? profilePicture,
    List<String>? pujaPictures,
    List<String>? pujaVideos,
    String? phoneNumber,
    dynamic withSamagriPrice,
    dynamic withoutSamagriPrice,
    bool? favourite,
  }) {
    return PujariContent(
      id: id ?? this.id,
      purohitName: purohitName ?? this.purohitName,
      aboutYourself: aboutYourself ?? this.aboutYourself,
      profilePictureUrl: profilePictureUrl ?? this.profilePictureUrl,
      city: city ?? this.city,
      avgRating: avgRating ?? this.avgRating,
      raingCount: raingCount ?? this.raingCount,
      experience: experience ?? this.experience,
      languages: languages ?? this.languages,
      rituals: rituals ?? this.rituals,
      pujaOfferings: pujaOfferings ?? this.pujaOfferings,
      lineages: lineages ?? this.lineages,
      profilePicture: profilePicture ?? this.profilePicture,
      pujaPictures: pujaPictures ?? this.pujaPictures,
      pujaVideos: pujaVideos ?? this.pujaVideos,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      withSamagriPrice: withSamagriPrice ?? this.withSamagriPrice,
      withoutSamagriPrice: withoutSamagriPrice ?? this.withoutSamagriPrice,
      favourite: favourite ?? this.favourite,
    );
  }
}


// class PujariContent {
//   final int? id;
//   final String? purohitName;
//   final String? aboutYourself;
//   final String? profilePictureUrl;
//   final String? city;
//   final int? avgRating;
//   final int? raingCount;
//   final String? experience;
//   final List<String>? languages;
//   final List<String>? rituals;
//   final List<String>? pujaOfferings;
//   final List<Lineage>? lineages;
//   final String? profilePicture;
//   final List<String>? pujaPictures;
//   final List<String>? pujaVideos;
//   final String? phoneNumber;
//   final dynamic withSamagriPrice;
//   final dynamic withoutSamagriPrice;
//   final bool? favourite;
//
//   PujariContent({
//     this.id,
//     this.purohitName,
//     this.aboutYourself,
//     this.profilePictureUrl,
//     this.city,
//     this.avgRating,
//     this.raingCount,
//     this.experience,
//     this.languages,
//     this.rituals,
//     this.pujaOfferings,
//     this.lineages,
//     this.profilePicture,
//     this.pujaPictures,
//     this.pujaVideos,
//     this.phoneNumber,
//     this.withSamagriPrice,
//     this.withoutSamagriPrice,
//     this.favourite,
//   });
//
//   factory PujariContent.fromJson(Map<String, dynamic> json) => PujariContent(
//     id: json["id"],
//     purohitName: json["purohitName"],
//     aboutYourself: json["aboutYourself"],
//     profilePictureUrl: json["profilePictureUrl"],
//     city: json["city"],
//     avgRating: json["avgRating"],
//     raingCount: json["raingCount"],
//     experience: json["experience"],
//     languages: json["languages"] == null
//         ? []
//         : List<String>.from(json["languages"].map((x) => x)),
//     rituals: json["rituals"] == null
//         ? []
//         : List<String>.from(json["rituals"].map((x) => x)),
//     pujaOfferings: json["pujaOfferings"] == null
//         ? []
//         : List<String>.from(json["pujaOfferings"].map((x) => x)),
//     lineages: json["lineages"] == null
//         ? []
//         : List<Lineage>.from(
//         json["lineages"].map((x) => Lineage.fromJson(x))),
//     profilePicture: json["profilePicture"],
//     pujaPictures: json["pujaPictures"] == null
//         ? []
//         : List<String>.from(json["pujaPictures"].map((x) => x)),
//     pujaVideos: json["pujaVideos"] == null
//         ? []
//         : List<String>.from(json["pujaVideos"].map((x) => x)),
//     phoneNumber: json["phoneNumber"],
//     withSamagriPrice: json["withSamagriPrice"],
//     withoutSamagriPrice: json["withoutSamagriPrice"],
//     favourite: json["favourite"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "purohitName": purohitName,
//     "aboutYourself": aboutYourself,
//     "profilePictureUrl": profilePictureUrl,
//     "city": city,
//     "avgRating": avgRating,
//     "raingCount": raingCount,
//     "experience": experience,
//     "languages": languages ?? [],
//     "rituals": rituals ?? [],
//     "pujaOfferings": pujaOfferings ?? [],
//     "lineages": lineages == null
//         ? []
//         : List<dynamic>.from(lineages!.map((x) => x.toJson())),
//     "profilePicture": profilePicture,
//     "pujaPictures": pujaPictures ?? [],
//     "pujaVideos": pujaVideos ?? [],
//     "phoneNumber": phoneNumber,
//     "withSamagriPrice": withSamagriPrice,
//     "withoutSamagriPrice": withoutSamagriPrice,
//     "favourite": favourite,
//   };
// }

class Lineage {
  final String? lineAgeOrTradition;

  Lineage({
    this.lineAgeOrTradition,
  });

  factory Lineage.fromJson(Map<String, dynamic> json) => Lineage(
    lineAgeOrTradition: json["lineAgeORTradition"],
  );

  Map<String, dynamic> toJson() => {
    "lineAgeORTradition": lineAgeOrTradition,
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

