class OnboardReqModel {
  final String fullName;
  final String gender;
  final String email;
  final String dob;
  final String countryCode;
  final String languageCode;
  final String phoneNumber;
  final String? platform;
  final String? inviteCode;
  final String? deviceId;

  OnboardReqModel({
    required this.fullName,
    required this.gender,
    required this.email,
    required this.dob,
    required this.countryCode,
    required this.languageCode,
    required this.phoneNumber,
    this.platform,
    this.inviteCode,
    this.deviceId,
  });

  Map<String, dynamic> toJson() => {
        "fullName": fullName,
        "gender": gender,
        "email": email,
        "dateOfBirth": dob,
        "countryCode": countryCode,
        "phoneNumber": phoneNumber,
        "platform": platform ?? 'NONE',
        "deviceAdId": deviceId ?? '',
        "languageCode": languageCode,
        "inviteCode": inviteCode,
      };
}
