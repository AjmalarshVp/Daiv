class PhoneVerificationRequest {
  final String phoneNumber;
  final String otp;
  final String countryCode;

  PhoneVerificationRequest({
    required this.phoneNumber,
    required this.otp,
    required this.countryCode,
  });

  factory PhoneVerificationRequest.fromJson(Map<String, dynamic> json) {
    return PhoneVerificationRequest(
      phoneNumber: json['phoneNumber'],
      otp: json['otp'],
        countryCode: json['countryCode'] ,

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'phoneNumber': phoneNumber,
      'countryCode': countryCode,
      'otp': otp,
    };
  }
}
