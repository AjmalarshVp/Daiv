import 'dart:convert';

class BannersModel {
  final List<BannerModel> banners;
  final int pageNumber;
  final int pageSize;
  final int totalElements;
  final int totalPages;
  final bool lastPage;

  BannersModel({
    required this.banners,
    required this.pageNumber,
    required this.pageSize,
    required this.totalElements,
    required this.totalPages,
    required this.lastPage,
  });

  factory BannersModel.fromJson(Map<String, dynamic> json) => BannersModel(
        banners: List<BannerModel>.from(
            json["banners"].map((x) => BannerModel.fromJson(x))),
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        lastPage: json["lastPage"],
      );
}

class BannerModel {
  final int bannerId;
  final int? productId;
  final int? subCategoryId;
  final String image;

  BannerModel({
    required this.bannerId,
    required this.productId,
    required this.subCategoryId,
    required this.image,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) => BannerModel(
        bannerId: json["bannerId"],
        productId: json["productId"],
        subCategoryId: json["subCategoryId"],
        image: json["image"],
      );
}

CommonBanner commonBannerFromJson(String str) =>
    CommonBanner.fromJson(json.decode(str));

String commonBannerToJson(CommonBanner data) => json.encode(data.toJson());

class CommonBanner {
  List<CBanner> banners;

  CommonBanner({
    required this.banners,
  });

  factory CommonBanner.fromJson(Map<String, dynamic> json) => CommonBanner(
        banners:
            List<CBanner>.from(json["banners"].map((x) => CBanner.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "banners": List<dynamic>.from(banners.map((x) => x.toJson())),
      };
}

class CBanner {
  int? id;
  String? bannerUrl;
  String? redirectUrl;
  String? internalCategory;
  int? referenceId;
  bool? internal;
  bool? redirectAvailable;

  CBanner({
    this.id,
    this.bannerUrl,
    this.redirectUrl,
    this.internalCategory,
    this.referenceId,
    this.internal,
    this.redirectAvailable,
  });

  factory CBanner.fromJson(Map<String, dynamic> json) => CBanner(
        id: json["id"],
        bannerUrl: json["bannerUrl"],
        redirectUrl: json["redirectUrl"],
        internalCategory: json["internalCategory"],
        referenceId: json["referenceId"],
        internal: json["internal"],
        redirectAvailable: json["redirectAvailable"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "bannerUrl": bannerUrl,
        "redirectUrl": redirectUrl,
        "internalCategory": internalCategory,
        "referenceId": referenceId,
        "internal": internal,
        "redirectAvailable": redirectAvailable,
      };
}
