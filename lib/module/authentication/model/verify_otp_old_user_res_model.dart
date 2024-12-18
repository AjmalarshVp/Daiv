class VerifyOtpOldUserResModel {
  final String accessToken;
  final String refreshTokenId;
  final int expiry;

  VerifyOtpOldUserResModel({
    required this.accessToken,
    required this.refreshTokenId,
    required this.expiry,
  });

  factory VerifyOtpOldUserResModel.fromJson(Map<String, dynamic> json) =>
      VerifyOtpOldUserResModel(
        accessToken: json["accessToken"],
        refreshTokenId: json["refreshToken"],
        expiry: json["expireAt"],
      );
}
