class JumbleGameResultModel {
  JumbleGameResultModel({
    required this.levelCompleted,
    required this.pointsEarned,
    required this.currentAttemptSuccessful,
    required this.gameCompleted,
  });

  final num? levelCompleted;
  final num? pointsEarned;
  final bool? currentAttemptSuccessful;
  final bool? gameCompleted;

  JumbleGameResultModel copyWith({
    num? levelCompleted,
    num? pointsEarned,
    bool? currentAttemptSuccessful,
    bool? gameCompleted,
  }) {
    return JumbleGameResultModel(
      levelCompleted: levelCompleted ?? this.levelCompleted,
      pointsEarned: pointsEarned ?? this.pointsEarned,
      currentAttemptSuccessful: currentAttemptSuccessful ?? this.currentAttemptSuccessful,
      gameCompleted: gameCompleted ?? this.gameCompleted,
    );
  }

  factory JumbleGameResultModel.fromJson(Map<String, dynamic> json){
    return JumbleGameResultModel(
      levelCompleted: json["levelCompleted"],
      pointsEarned: json["pointsEarned"],
      currentAttemptSuccessful: json["currentAttemptSuccessful"],
      gameCompleted: json["gameCompleted"],
    );
  }

  Map<String, dynamic> toJson() => {
    "levelCompleted": levelCompleted,
    "pointsEarned": pointsEarned,
    "currentAttemptSuccessful": currentAttemptSuccessful,
    "gameCompleted": gameCompleted,
  };

}