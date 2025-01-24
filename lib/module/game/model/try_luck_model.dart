class TryLuckModel {
  TryLuckModel({
    required this.tryLocks,
    required this.timeLeft,
    required this.played,
  });

  final List<TryLock> tryLocks;
  final String? timeLeft;
  final bool played;

  TryLuckModel copyWith({
    List<TryLock>? tryLocks,
    String? timeLeft,
    required bool played,
  }) {
    return TryLuckModel(
      tryLocks: tryLocks ?? this.tryLocks,
      timeLeft: timeLeft ?? this.timeLeft,
      played: played,
    );
  }

  factory TryLuckModel.fromJson(Map<String, dynamic> json) {
    return TryLuckModel(
      tryLocks: json["tryLocks"] == null
          ? []
          : List<TryLock>.from(
              json["tryLocks"]!.map((x) => TryLock.fromJson(x))),
      timeLeft: json["timeLeft"],
      played: json["played"],
    );
  }

  Map<String, dynamic> toJson() => {
        "tryLocks": tryLocks.map((x) => x?.toJson()).toList(),
        "timeLeft": timeLeft,
        "played": played,
      };
}

class TryLock {
  TryLock({
    required this.id,
    required this.coins,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? id;
  final num? coins;
  final num? createdBy;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  TryLock copyWith({
    int? id,
    num? coins,
    num? createdBy,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TryLock(
      id: id ?? this.id,
      coins: coins ?? this.coins,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory TryLock.fromJson(Map<String, dynamic> json) {
    return TryLock(
      id: json["id"],
      coins: json["coins"],
      createdBy: json["createdBy"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "coins": coins,
        "createdBy": createdBy,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}
