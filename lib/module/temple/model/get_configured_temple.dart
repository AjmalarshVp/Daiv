

class GetConfiguredTempleModel {
  int userId;
  List<FrameDietyUrlMapList> frameDietyUrlMapList;

  GetConfiguredTempleModel({
    required this.userId,
    required this.frameDietyUrlMapList,
  });

  factory GetConfiguredTempleModel.fromJson(Map<String, dynamic> json) => GetConfiguredTempleModel(
    userId: json["userId"],
    frameDietyUrlMapList: List<FrameDietyUrlMapList>.from(json["frameDietyUrlMapList"].map((x) => FrameDietyUrlMapList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "frameDietyUrlMapList": List<dynamic>.from(frameDietyUrlMapList.map((x) => x.toJson())),
  };
}

class FrameDietyUrlMapList {
  int framePosition;
  String dietyUrl;
  String beejMantraName;
  String beejMantraUrl;
  String stotraName;
  String stotraUrl;
  int deityId;

  FrameDietyUrlMapList({
    required this.framePosition,
    required this.dietyUrl,
    required this.beejMantraName,
    required this.beejMantraUrl,
    required this.stotraName,
    required this.stotraUrl,
    required this.deityId,
  });

  factory FrameDietyUrlMapList.fromJson(Map<String, dynamic> json) => FrameDietyUrlMapList(
    framePosition: json["framePosition"],
    dietyUrl: json["dietyUrl"],
    beejMantraName: json["beejMantraName"],
    beejMantraUrl: json["beejMantraUrl"],
    stotraName: json["stotraName"],
    stotraUrl: json["stotraUrl"],
    deityId: json["deityId"],
  );

  Map<String, dynamic> toJson() => {
    "framePosition": framePosition,
    "dietyUrl": dietyUrl,
    "beejMantraName": beejMantraName,
    "beejMantraUrl": beejMantraUrl,
    "stotraName": stotraName,
    "stotraUrl": stotraUrl,
    "deityId": deityId,
  };
}
