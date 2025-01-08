class FollowersFollowingModel {
  FollowersFollowingModel({
    required this.followersCount,
    required this.followingCount,
  });

  final num? followersCount;
  final num? followingCount;

  FollowersFollowingModel copyWith({
    num? followersCount,
    num? followingCount,
  }) {
    return FollowersFollowingModel(
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
    );
  }

  factory FollowersFollowingModel.fromJson(Map<String, dynamic> json) {
    return FollowersFollowingModel(
      followersCount: json["followersCount"],
      followingCount: json["followingCount"],
    );
  }

  Map<String, dynamic> toJson() => {
        "followersCount": followersCount,
        "followingCount": followingCount,
      };
}
