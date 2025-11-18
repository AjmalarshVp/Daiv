import 'dart:convert';

HomeScreenReel homeScreenReelFromJson(String str) =>
    HomeScreenReel.fromJson(json.decode(str));

String homeScreenReelToJson(HomeScreenReel data) => json.encode(data.toJson());

class HomeScreenReel {
  List<HomeScreeReelData>? content;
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

  HomeScreenReel({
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

  factory HomeScreenReel.fromJson(Map<String, dynamic> json) => HomeScreenReel(
        content: json["content"] == null
            ? []
            : List<HomeScreeReelData>.from(
                json["content"]!.map((x) => HomeScreeReelData.fromJson(x))),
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

class HomeScreeReelData {
  int? id;
  int? pujaId;
  String? title;
  String? thumbnatilUrl;
  String? videoUrl;
  bool? isLiked;
  int? likeCount;

  HomeScreeReelData(
      {this.id,
      this.title,
      this.thumbnatilUrl,
      this.videoUrl,
      this.isLiked,
      this.pujaId,
      this.likeCount});

  factory HomeScreeReelData.fromJson(Map<String, dynamic> json) =>
      HomeScreeReelData(
          id: json["id"],
          pujaId: json["pujaId"],
          title: json["title"],
          thumbnatilUrl: json["thumbnatilUrl"],
          videoUrl: json["videoUrl"],
          isLiked: json["isLiked"],
          likeCount: json["likeCount"]);

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "thumbnatilUrl": thumbnatilUrl,
        "videoUrl": videoUrl,
        "isLiked": isLiked,
        "pujaId": pujaId
      };
}

class Pageable {
  int? pageNumber;
  int? pageSize;
  Sort? sort;
  int? offset;
  bool? paged;
  bool? unpaged;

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
