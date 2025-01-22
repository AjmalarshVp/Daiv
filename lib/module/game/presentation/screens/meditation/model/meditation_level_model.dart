class MeditationModel {
  int currentLevel;
  List<Meditation> meditations;

  MeditationModel({
    required this.currentLevel,
    required this.meditations,
  });

  factory MeditationModel.fromJson(Map<String, dynamic> json) =>
      MeditationModel(
        currentLevel: json["currentLevel"] ?? 0,
        meditations: List<Meditation>.from(
            json["meditations"].map((x) => Meditation.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "currentLevel": currentLevel,
        "meditations": List<dynamic>.from(meditations.map((x) => x.toJson())),
      };
}

class Meditation {
  int meditationId;
  int level;
  String quote;
  String image;
  String music;

  Meditation({
    required this.meditationId,
    required this.level,
    required this.quote,
    required this.image,
    required this.music,
  });

  factory Meditation.fromJson(Map<String, dynamic> json) => Meditation(
        meditationId: json["meditationId"],
        level: json["level"],
        quote: json["quote"],
        image: json["image"],
        music: json["music"],
      );

  Map<String, dynamic> toJson() => {
        "meditationId": meditationId,
        "level": level,
        "quote": quote,
        "image": image,
        "music": music,
      };
}
