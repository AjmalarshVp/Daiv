class RefreshTokenResModel {
  final String accessToken;
  final String refreshTokenId;
  final int expiry;

  RefreshTokenResModel({
    required this.accessToken,
    required this.refreshTokenId,
    required this.expiry,
  });

  factory RefreshTokenResModel.fromJson(Map<String, dynamic> json) =>
      RefreshTokenResModel(
        accessToken: json["accessToken"],
        refreshTokenId: json["refreshToken"],
        expiry: json["expireAt"],
      );
}
