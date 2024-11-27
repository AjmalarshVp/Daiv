class VerifyOtpNewUserReqModel {
  final String phoneNumber;
  final String otp;

  VerifyOtpNewUserReqModel({
    required this.phoneNumber,
    required this.otp,
  });

  Map<String, dynamic> toJson() => {
        "phoneNumber": phoneNumber,
        "otp": otp,
      };
}
