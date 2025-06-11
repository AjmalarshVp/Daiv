class GetConfiguredTempleModel {
  int userId;
  List<FrameDietyUrlMapList> frameDietyUrlMapList;

  GetConfiguredTempleModel({
    required this.userId,
    required this.frameDietyUrlMapList,
  });

  factory GetConfiguredTempleModel.fromJson(Map<String, dynamic> json) => GetConfiguredTempleModel(
    userId: json["currentDietyId"],
    frameDietyUrlMapList: List<FrameDietyUrlMapList>.from(json["data"].map((x) => FrameDietyUrlMapList.fromJson(x))),
  );

  // Map<String, dynamic> toJson() => {
  //   "currentDietyId": userId,
  //   "data": List<dynamic>.from(frameDietyUrlMapList.map((x) => x.toJson())),
  // };
}


class FrameDietyUrlMapList {
  final int parentId;
  final String parentDietyUrl;
  final List<String> deityData;
  final int beejMantraId;
  final String beejMantraUrl;
  final int stotraId;
  final String stotraUrl;
  final bool isCurrent;

  FrameDietyUrlMapList({
    required this.parentId,
    required this.parentDietyUrl,
    required this.deityData,
    required this.beejMantraId,
    required this.beejMantraUrl,
    required this.stotraId,
    required this.stotraUrl,
    required this.isCurrent,
  });

  factory FrameDietyUrlMapList.fromJson(Map<String, dynamic> json) {
    return FrameDietyUrlMapList(
      parentId: json['parentId'],
      parentDietyUrl: json['parentDietyUrl'],
      deityData: List<String>.from(json['deityData']),
      beejMantraId: json['beejMantraId'],
      beejMantraUrl: json['beejMantraUrl'],
      stotraId: json['stotraId'],
      stotraUrl: json['stotraUrl'],
      isCurrent: json['current'],
    );
  }
}


// class FrameDietyUrlMapList {
//   int framePosition;
//   String dietyUrl;
//   String beejMantraName;
//   String beejMantraUrl;
//   String stotraName;
//   String stotraUrl;
//   int deityId;
//
//   FrameDietyUrlMapList({
//     required this.framePosition,
//     required this.dietyUrl,
//     required this.beejMantraName,
//     required this.beejMantraUrl,
//     required this.stotraName,
//     required this.stotraUrl,
//     required this.deityId,
//   });
//
//   factory FrameDietyUrlMapList.fromJson(Map<String, dynamic> json) => FrameDietyUrlMapList(
//     framePosition: json["framePosition"],
//     dietyUrl: json["dietyUrl"],
//     beejMantraName: json["beejMantraName"],
//     beejMantraUrl: json["beejMantraUrl"],
//     stotraName: json["stotraName"],
//     stotraUrl: json["stotraUrl"],
//     deityId: json["deityId"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "framePosition": framePosition,
//     "dietyUrl": dietyUrl,
//     "beejMantraName": beejMantraName,
//     "beejMantraUrl": beejMantraUrl,
//     "stotraName": stotraName,
//     "stotraUrl": stotraUrl,
//     "deityId": deityId,
//   };
// }
