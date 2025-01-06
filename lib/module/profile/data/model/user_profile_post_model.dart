class UserProfilePost {
  final String fullName;
  final String phoneNumber;
  final String bio;
  final String email;
  final String countryCode;
  final String address;
  final String profilePicture;
  UserProfilePost({
    required this.fullName,
    required this.phoneNumber,
    required this.bio,
    required this.email,
    required this.address,
    required this.countryCode,
    required this.profilePicture,
  });

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'bio': bio,
      'email': email,
      'address': bio,
      'countryCode': countryCode,
      'profilePicture': profilePicture,
    };
  }
}
