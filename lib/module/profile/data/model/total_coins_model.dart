class TotalCoinsModel {
  TotalCoinsModel({
    required this.totalPointsEarned,
  });

  final num? totalPointsEarned;

  TotalCoinsModel copyWith({
    num? totalPointsEarned,
  }) {
    return TotalCoinsModel(
      totalPointsEarned: totalPointsEarned ?? this.totalPointsEarned,
    );
  }

  factory TotalCoinsModel.fromJson(Map<String, dynamic> json){
    return TotalCoinsModel(
      totalPointsEarned: json["totalPointsEarned"],
    );
  }

  Map<String, dynamic> toJson() => {
    "totalPointsEarned": totalPointsEarned,
  };

}
