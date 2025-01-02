class JumbleGameLevelsModel {
  JumbleGameLevelsModel({
    required this.userJumbleMap,
    required this.nextLevel,
  });

  final Map<String, bool> userJumbleMap;
  final dynamic nextLevel;

  JumbleGameLevelsModel copyWith({
    Map<String, bool>? userJumbleMap,
    dynamic? nextLevel,
  }) {
    return JumbleGameLevelsModel(
      userJumbleMap: userJumbleMap ?? this.userJumbleMap,
      nextLevel: nextLevel ?? this.nextLevel,
    );
  }

  factory JumbleGameLevelsModel.fromJson(Map<String, dynamic> json){
    return JumbleGameLevelsModel(
      userJumbleMap: Map.from(json["userJumbleMap"]).map((k, v) => MapEntry<String, bool>(k, v)),
      nextLevel: json["nextLevel"],
    );
  }

  Map<String, dynamic> toJson() => {
    "userJumbleMap": Map.from(userJumbleMap).map((k, v) => MapEntry<String, dynamic>(k, v)),
    "nextLevel": nextLevel,
  };

}
