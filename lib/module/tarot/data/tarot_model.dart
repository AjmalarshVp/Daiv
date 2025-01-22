class TarotModel {
  TarotModel({
    required this.id,
    required this.tarotContents,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? id;
  final String? tarotContents;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  TarotModel copyWith({
    int? id,
    String? tarotContents,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TarotModel(
      id: id ?? this.id,
      tarotContents: tarotContents ?? this.tarotContents,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory TarotModel.fromJson(Map<String, dynamic> json){
    return TarotModel(
      id: json["id"],
      tarotContents: json["tarotContents"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "tarotContents": tarotContents,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
  };

}
