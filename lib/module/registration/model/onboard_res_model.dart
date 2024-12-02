class OnboardResModel {
  final String accessToken;
  final String refreshTokenId;
  final int expiry;

  OnboardResModel({
    required this.accessToken,
    required this.refreshTokenId,
    required this.expiry,
  });

  factory OnboardResModel.fromJson(Map<String, dynamic> json) =>
      OnboardResModel(
        accessToken: json["accessToken"],
        refreshTokenId: json["refreshToken"],
        expiry: json["expireAt"],
      );
}
