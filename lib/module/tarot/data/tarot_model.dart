class TarotModel {
  TarotModel({
    required this.id,
    required this.tarotContents,
    required this.createdAt,
    required this.updatedAt,
    required this.cardIndex,
    required this.firstTimePlayed,
    required this.timeLeft,
  });

  final int? id;
  final String? tarotContents;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? cardIndex;
  final bool firstTimePlayed;
  final String timeLeft;

  TarotModel copyWith({
    int? id,
    required String tarotContents,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TarotModel(
      id: id ?? this.id,
      tarotContents: tarotContents ?? this.tarotContents,
      cardIndex: cardIndex,
      timeLeft: timeLeft,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      firstTimePlayed: firstTimePlayed,
    );
  }

  factory TarotModel.fromJson(Map<String, dynamic> json) {
    return TarotModel(
      id: json["id"],
      tarotContents: json["tarotContents"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
      cardIndex: json["cardIndex"],
      firstTimePlayed: json["firstTimePlayed"],
      timeLeft: json["timeLeft"] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "tarotContents": tarotContents,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "firstTimePlayed": firstTimePlayed,
        "cardIndex": cardIndex,
        "timeLeft": timeLeft,
      };
}
