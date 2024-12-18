class VerifyOtpOldUserReqModel {
  final String countryCode;
  final int phoneNumber;
  final String otp;

  VerifyOtpOldUserReqModel({
    required this.countryCode,
    required this.phoneNumber,
    required this.otp,
  });

  Map<String, dynamic> toJson() => {
        "countryCode": countryCode,
        "phoneNumber": phoneNumber,
        "otp": otp,
      };
}
