// To parse this JSON data, do
//
//     final homeBannerModel = homeBannerModelFromJson(jsonString);

import 'dart:convert';

HomeBannerModel homeBannerModelFromJson(String str) => HomeBannerModel.fromJson(json.decode(str));

String homeBannerModelToJson(HomeBannerModel data) => json.encode(data.toJson());

class HomeBannerModel {
  final List<HomeBanner>? banners;

  HomeBannerModel({
    this.banners,
  });

  factory HomeBannerModel.fromJson(Map<String, dynamic> json) => HomeBannerModel(
    banners: json["banners"] == null ? [] : List<HomeBanner>.from(json["banners"]!.map((x) => HomeBanner.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "banners": banners == null ? [] : List<dynamic>.from(banners!.map((x) => x.toJson())),
  };
}

class HomeBanner {
  final int? id;
  final String? bannerUrl;
  final String? redirectUrl;
  final bool? redirectAvailable;

  HomeBanner({
    this.id,
    this.bannerUrl,
    this.redirectUrl,
    this.redirectAvailable,
  });

  factory HomeBanner.fromJson(Map<String, dynamic> json) => HomeBanner(
    id: json["id"],
    bannerUrl: json["bannerUrl"],
    redirectUrl: json["redirectUrl"],
    redirectAvailable: json["redirectAvailable"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "bannerUrl": bannerUrl,
    "redirectUrl": redirectUrl,
    "redirectAvailable": redirectAvailable,
  };
}
