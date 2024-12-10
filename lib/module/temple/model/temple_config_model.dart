class TempleConfig {
  List<Configuration> frameDietyMapList;

  TempleConfig({
    required this.frameDietyMapList,
  });

  factory TempleConfig.fromJson(Map<String, dynamic> json) => TempleConfig(
        frameDietyMapList: List<Configuration>.from(
            json["frameDietyMapList"].map((x) => Configuration.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "frameDietyMapList":
            List<dynamic>.from(frameDietyMapList.map((x) => x.toJson())),
      };
}

class Configuration {
  int framePosition;
  int dietyId;

  Configuration({
    required this.framePosition,
    required this.dietyId,
  });

  factory Configuration.fromJson(Map<String, dynamic> json) => Configuration(
        framePosition: json["framePosition"],
        dietyId: json["dietyId"],
      );

  Map<String, dynamic> toJson() => {
        "framePosition": framePosition,
        "dietyId": dietyId,
      };
}
