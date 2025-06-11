
import 'dart:convert';
OtherUserProfileModel otherUserProfileModelFromJson(String str) => OtherUserProfileModel.fromJson(json.decode(str));

String otherUserProfileModelToJson(OtherUserProfileModel data) => json.encode(data.toJson());

class OtherUserProfileModel {
  int? id;
  String? fullName;
  String? bio;
  String? profilePictureUrl;
  bool? isFollowing;
  int? totalCoins;
  int? noOfFollowers;
  int? noOfFollowing;

  OtherUserProfileModel({
    this.id,
    this.fullName,
    this.bio,
    this.profilePictureUrl,
    this.isFollowing,
    this.totalCoins,
    this.noOfFollowers,
    this.noOfFollowing,
  });

  factory OtherUserProfileModel.fromJson(Map<String, dynamic> json) => OtherUserProfileModel(
    id: json["id"],
    fullName: json["fullName"],
    bio: json["bio"],
    profilePictureUrl: json["profilePictureUrl"],
    isFollowing: json["isFollowing"],
    totalCoins: json["totalCoins"],
    noOfFollowers: json["noOfFollowers"],
    noOfFollowing: json["noOfFollowing"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "fullName": fullName,
    "bio": bio,
    "profilePictureUrl": profilePictureUrl,
    "isFollowing": isFollowing,
    "totalCoins": totalCoins,
    "noOfFollowers": noOfFollowers,
    "noOfFollowing": noOfFollowing,
  };
}
