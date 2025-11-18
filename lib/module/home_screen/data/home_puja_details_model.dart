// To parse this JSON data, do
//
//     final homePujaDetailsModel = homePujaDetailsModelFromJson(jsonString);

import 'dart:convert';

HomePujaDetailsModel homePujaDetailsModelFromJson(String str) =>
    HomePujaDetailsModel.fromJson(json.decode(str));

String homePujaDetailsModelToJson(HomePujaDetailsModel data) =>
    json.encode(data.toJson());

class HomePujaDetailsModel {
  int? id;
  String? pujaTitle;
  String? pujaDescription;
  String? pujaAdditionalInfo;
  String? pujaInstructions;
  num? individualPrice;
  num? familyPrice;
  num? familyMemberCount;
  String? thumbnailImage;
  List<String>? posterImage;
  DateTime? startDate;
  DateTime? endDate;
  bool? active;
  bool? sameDate;

  HomePujaDetailsModel({
    this.id,
    this.pujaTitle,
    this.pujaDescription,
    this.pujaInstructions,
    this.pujaAdditionalInfo,
    this.individualPrice,
    this.familyPrice,
    this.familyMemberCount,
    this.thumbnailImage,
    this.posterImage,
    this.startDate,
    this.endDate,
    this.active,
    this.sameDate,
  });

  factory HomePujaDetailsModel.fromJson(Map<String, dynamic> json) =>
      HomePujaDetailsModel(
        id: json["id"],
        pujaTitle: json["pujaTitle"],
        pujaDescription: json["pujaDescription"],
        pujaInstructions: json["pujaInstructions"],
        pujaAdditionalInfo: json["pujaAdditionalInfo"],
        individualPrice: json["individualPrice"],
        familyPrice: json["familyPrice"],
        familyMemberCount: json["familyMemberCount"],
        thumbnailImage: json["thumbnailImage"],
        posterImage: json["posterImage"] == null
            ? []
            : List<String>.from(json["posterImage"]!.map((x) => x)),
        startDate: json["startDate"] == null
            ? null
            : DateTime.parse(json["startDate"]),
        endDate:
            json["endDate"] == null ? null : DateTime.parse(json["endDate"]),
        active: json["active"],
        sameDate: json["sameDate"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "pujaTitle": pujaTitle,
        "pujaDescription": pujaDescription,
        "pujaInstructions": pujaInstructions,
        "pujaAdditionalInfo": pujaAdditionalInfo,
        "individualPrice": individualPrice,
        "familyPrice": familyPrice,
        "familyMemberCount": familyMemberCount,
        "thumbnailImage": thumbnailImage,
        "posterImage": posterImage == null
            ? []
            : List<dynamic>.from(posterImage!.map((x) => x)),
        "startDate":
            "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
        "endDate":
            "${endDate!.year.toString().padLeft(4, '0')}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')}",
        "active": active,
        "sameDate": sameDate,
      };
}
