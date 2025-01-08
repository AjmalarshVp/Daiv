class UserProfileModel {
  UserProfileModel({
    required this.profileId,
    required this.fullName,
    required this.gender,
    required this.email,
    required this.countryCode,
    required this.phoneNumber,
    required this.address,
    required this.bio,
    required this.profilePicturePath,
    required this.totalFriends,
    required this.levelCompleted,
    required this.signUpStage,
    required this.emailVerified,
  });

  final dynamic profileId;
  final String? fullName;
  final dynamic gender;
  final String? email;
  final String? countryCode;
  final String? phoneNumber;
  final dynamic address;
  final dynamic bio;
  final dynamic profilePicturePath;
  final dynamic totalFriends;
  final dynamic levelCompleted;
  final String? signUpStage;
  final bool? emailVerified;

  UserProfileModel copyWith({
    dynamic? profileId,
    String? fullName,
    dynamic? gender,
    String? email,
    String? countryCode,
    String? phoneNumber,
    dynamic? address,
    dynamic? bio,
    dynamic? profilePicturePath,
    dynamic? totalFriends,
    dynamic? levelCompleted,
    String? signUpStage,
    bool? emailVerified,
  }) {
    return UserProfileModel(
      profileId: profileId ?? this.profileId,
      fullName: fullName ?? this.fullName,
      gender: gender ?? this.gender,
      email: email ?? this.email,
      countryCode: countryCode ?? this.countryCode,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      bio: bio ?? this.bio,
      profilePicturePath: profilePicturePath ?? this.profilePicturePath,
      totalFriends: totalFriends ?? this.totalFriends,
      levelCompleted: levelCompleted ?? this.levelCompleted,
      signUpStage: signUpStage ?? this.signUpStage,
      emailVerified: emailVerified ?? this.emailVerified,
    );
  }

  factory UserProfileModel.fromJson(Map<String, dynamic> json){
    return UserProfileModel(
      profileId: json["profileId"],
      fullName: json["fullName"],
      gender: json["gender"],
      email: json["email"],
      countryCode: json["countryCode"],
      phoneNumber: json["phoneNumber"],
      address: json["address"],
      bio: json["bio"],
      profilePicturePath: json["profilePicturePath"],
      totalFriends: json["totalFriends"],
      levelCompleted: json["levelCompleted"],
      signUpStage: json["signUpStage"],
      emailVerified: json["emailVerified"],
    );
  }

  Map<String, dynamic> toJson() => {
    "profileId": profileId,
    "fullName": fullName,
    "gender": gender,
    "email": email,
    "countryCode": countryCode,
    "phoneNumber": phoneNumber,
    "address": address,
    "bio": bio,
    "profilePicturePath": profilePicturePath,
    "totalFriends": totalFriends,
    "levelCompleted": levelCompleted,
    "signUpStage": signUpStage,
    "emailVerified": emailVerified,
  };

}
