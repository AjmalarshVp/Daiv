class BhagyaChakraModel {
  List<BhagyaChakraResponse> bhagyaChakraResponses;
  bool played;
  String timeLeft;

  BhagyaChakraModel({
    required this.bhagyaChakraResponses,
    required this.played,
    required this.timeLeft,
  });

  factory BhagyaChakraModel.fromJson(Map<String, dynamic> json) =>
      BhagyaChakraModel(
        bhagyaChakraResponses: List<BhagyaChakraResponse>.from(
            json["bhagyaChakraResponses"]
                .map((x) => BhagyaChakraResponse.fromJson(x))),
        played: json["played"],
        timeLeft: json["timeLeft"],
      );

  Map<String, dynamic> toJson() => {
        "bhagyaChakraResponses":
            List<dynamic>.from(bhagyaChakraResponses.map((x) => x.toJson())),
        "played": played,
        "timeLeft": timeLeft,
      };
}

class BhagyaChakraResponse {
  int id;
  String name;
  int coin;
  String language;
  bool isCoin;
  int createdBy;
  DateTime createdAt;
  DateTime updatedAt;

  BhagyaChakraResponse({
    required this.id,
    required this.name,
    required this.coin,
    required this.language,
    required this.isCoin,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BhagyaChakraResponse.fromJson(Map<String, dynamic> json) =>
      BhagyaChakraResponse(
        id: json["id"],
        name: json["name"],
        coin: json["coin"],
        language: json["language"],
        isCoin: json["isCoin"],
        createdBy: json["createdBy"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "coin": coin,
        "language": language,
        "isCoin": isCoin,
        "createdBy": createdBy,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
      };
}
