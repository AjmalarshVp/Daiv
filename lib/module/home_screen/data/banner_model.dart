// To parse this JSON data, do
//
//     final homeBannerModel = homeBannerModelFromJson(jsonString);

import 'dart:convert';

HomeBannerModel homeBannerModelFromJson(String str) => HomeBannerModel.fromJson(json.decode(str));

String homeBannerModelToJson(HomeBannerModel data) => json.encode(data.toJson());

class HomeBannerModel {
  final List<Banner>? banners;

  HomeBannerModel({
    this.banners,
  });

  factory HomeBannerModel.fromJson(Map<String, dynamic> json) => HomeBannerModel(
    banners: json["banners"] == null ? [] : List<Banner>.from(json["banners"]!.map((x) => Banner.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "banners": banners == null ? [] : List<dynamic>.from(banners!.map((x) => x.toJson())),
  };
}

class Banner {
  final int? id;
  final String? bannerUrl;
  final String? redirectUrl;
  final bool? redirectAvailable;

  Banner({
    this.id,
    this.bannerUrl,
    this.redirectUrl,
    this.redirectAvailable,
  });

  factory Banner.fromJson(Map<String, dynamic> json) => Banner(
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
