class TryLuckModel {
  List<TryLock> tryLocks;
  bool played;

  TryLuckModel({
    required this.tryLocks,
    required this.played,
  });

  factory TryLuckModel.fromJson(Map<String, dynamic> json) => TryLuckModel(
        tryLocks: List<TryLock>.from(
            json["tryLocks"].map((x) => TryLock.fromJson(x))),
        played: json["played"],
      );

  Map<String, dynamic> toJson() => {
        "tryLocks": List<dynamic>.from(tryLocks.map((x) => x.toJson())),
        "played": played,
      };
}

class TryLock {
  int id;
  int coins;
  int createdBy;
  DateTime createdAt;
  DateTime updatedAt;

  TryLock({
    required this.id,
    required this.coins,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TryLock.fromJson(Map<String, dynamic> json) => TryLock(
        id: json["id"],
        coins: json["coins"],
        createdBy: json["createdBy"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "coins": coins,
        "createdBy": createdBy,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
      };
}
