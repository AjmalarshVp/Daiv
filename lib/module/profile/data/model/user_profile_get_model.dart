class UserProfileGetModel {
  final int? profileId;
  final String fullName;
  final String? gender;
  final String email;
  final String countryCode;
  final String phoneNumber;
  final String? address;
  final String? bio;
  final String? profilePicturePath;
  final int? totalFriends;
  final int? levelCompleted;
  final int? signUpStage;

  UserProfileGetModel({
    this.profileId,
    required this.fullName,
    this.gender,
    required this.email,
    required this.countryCode,
    required this.phoneNumber,
    this.address,
    this.bio,
    this.profilePicturePath,
    this.totalFriends,
    this.levelCompleted,
    this.signUpStage,
  });

  factory UserProfileGetModel.fromJson(Map<String, dynamic> json) {
    return UserProfileGetModel(
      profileId: json['profileId'],
      fullName: json['fullName'],
      gender: json['gender'],
      email: json['email'],
      countryCode: json['countryCode'],
      phoneNumber: json['phoneNumber'],
      address: json['address'],
      bio: json['bio'],
      profilePicturePath: json['profilePicturePath'],
      totalFriends: json['totalFriends'],
      levelCompleted: json['levelCompleted'],
      signUpStage: json['signUpStage'],
    );
  }
}
