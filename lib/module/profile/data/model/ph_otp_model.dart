class PhOtpSent {
  final String countryCode;
  final String phoneNumber;

  PhOtpSent({
    required this.countryCode,
    required this.phoneNumber,
  });

  factory PhOtpSent.fromJson(Map<String, dynamic> json) {
    return PhOtpSent(
      countryCode: json['countryCode'],
      phoneNumber: json['phoneNumber'],
    );
  }
}
