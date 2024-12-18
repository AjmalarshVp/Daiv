class GetConfiguredTempleModel {
  int userId;
  List<FrameDietyUrlMapList> frameDietyUrlMapList;

  GetConfiguredTempleModel({
    required this.userId,
    required this.frameDietyUrlMapList,
  });

  factory GetConfiguredTempleModel.fromJson(Map<String, dynamic> json) =>
      GetConfiguredTempleModel(
        userId: json["userId"],
        frameDietyUrlMapList: List<FrameDietyUrlMapList>.from(
            json["frameDietyUrlMapList"]
                .map((x) => FrameDietyUrlMapList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "frameDietyUrlMapList":
            List<dynamic>.from(frameDietyUrlMapList.map((x) => x.toJson())),
      };
}

class FrameDietyUrlMapList {
  int framePosition;
  String dietyUrl;

  FrameDietyUrlMapList({
    required this.framePosition,
    required this.dietyUrl,
  });

  factory FrameDietyUrlMapList.fromJson(Map<String, dynamic> json) =>
      FrameDietyUrlMapList(
        framePosition: json["framePosition"],
        dietyUrl: json["dietyUrl"],
      );

  Map<String, dynamic> toJson() => {
        "framePosition": framePosition,
        "dietyUrl": dietyUrl,
      };
}
