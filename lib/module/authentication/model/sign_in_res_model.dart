class SignInResModel {
  bool userExists;
  String languageCode;

  SignInResModel({
    required this.userExists,
    required this.languageCode,
  });

  factory SignInResModel.fromJson(Map<String, dynamic> json) => SignInResModel(
        userExists: json["userExist"],
        languageCode: json["languageCode"],
      );
}
