

import 'dart:convert';

CreateYourMandirModel createYourMandirModelFromJson(String str) => CreateYourMandirModel.fromJson(json.decode(str));

String createYourMandirModelToJson(CreateYourMandirModel data) => json.encode(data.toJson());

class CreateYourMandirModel {
  String? dietyBannerUrl;
  bool? lighted;

  CreateYourMandirModel({
    this.dietyBannerUrl,
    this.lighted,
  });

  factory CreateYourMandirModel.fromJson(Map<String, dynamic> json) => CreateYourMandirModel(
    dietyBannerUrl: json["dietyBannerUrl"],
    lighted: json["lighted"],
  );

  Map<String, dynamic> toJson() => {
    "dietyBannerUrl": dietyBannerUrl,
    "lighted": lighted,
  };
}
