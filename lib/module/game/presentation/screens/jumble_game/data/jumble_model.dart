import 'dart:convert';

JumbleGame jumbleGameFromJson(String str) =>
    JumbleGame.fromJson(json.decode(str));

String jumbleGameToJson(JumbleGame data) => json.encode(data.toJson());

class JumbleGame {
  String? title;
  String? imageUrl;
  String? description;
  int? rowCount;
  int? nextLevel;
  List<String>? jumbledWords;

  JumbleGame({
    this.title,
    this.imageUrl,
    this.description,
    this.rowCount,
    this.nextLevel,
    this.jumbledWords,
  });

  factory JumbleGame.fromJson(Map<String, dynamic> json) => JumbleGame(
        title: json["title"],
        imageUrl: json["imageUrl"],
        description: json["description"],
        rowCount: json["rowCount"],
        nextLevel: json["nextLevel"],
        jumbledWords: json["jumbledWords"] == null
            ? []
            : List<String>.from(json["jumbledWords"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "imageUrl": imageUrl,
        "description": description,
        "rowCount": rowCount,
        "nextLevel": nextLevel,
        "jumbledWords": jumbledWords == null
            ? []
            : List<dynamic>.from(jumbledWords!.map((x) => x)),
      };
}
