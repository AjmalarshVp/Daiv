class SignInReqModel {
  String countryCode;
  int phoneNumber;

  SignInReqModel({
    required this.countryCode,
    required this.phoneNumber,
  });

  Map<String, dynamic> toJson() => {
        "countryCode": countryCode,
        "phoneNumber": phoneNumber,
      };
}
