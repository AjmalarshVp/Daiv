class NotificationModel {
  List<Today> today;
  List<dynamic> allMessages;

  NotificationModel({
    required this.today,
    required this.allMessages,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      NotificationModel(
        today: List<Today>.from(json["today"].map((x) => Today.fromJson(x))),
        allMessages: List<AllMessages>.from(
            json["allMessages"].map((x) => AllMessages.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "today": List<dynamic>.from(today.map((x) => x.toJson())),
        "allMessages": List<dynamic>.from(allMessages.map((x) => x)),
      };
}

class Today {
  String title;
  String message;
  String sentAt;
  String subCategory;
  String path;
  String buttonContent;
  dynamic referenceId;

  Today({
    required this.title,
    required this.message,
    required this.sentAt,
    required this.subCategory,
    required this.path,
    required this.buttonContent,
    required this.referenceId,
  });

  factory Today.fromJson(Map<String, dynamic> json) => Today(
        title: json["title"],
        message: json["message"],
        sentAt: json["sentAt"],
        subCategory: json["subCategory"],
        path: json["path"],
        buttonContent: json["buttonContent"],
        referenceId: json["referenceId"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "message": message,
        "sentAt": sentAt,
        "subCategory": subCategory,
        "path": path,
        "buttonContent": buttonContent,
        "referenceId": referenceId,
      };
}

class AllMessages {
  String title;
  String message;
  String sentAt;
  String subCategory;
  String path;
  String buttonContent;
  dynamic referenceId;

  AllMessages({
    required this.title,
    required this.message,
    required this.sentAt,
    required this.subCategory,
    required this.path,
    required this.buttonContent,
    required this.referenceId,
  });

  factory AllMessages.fromJson(Map<String, dynamic> json) => AllMessages(
        title: json["title"],
        message: json["message"],
        sentAt: json["sentAt"],
        subCategory: json["subCategory"],
        path: json["path"],
        buttonContent: json["buttonContent"],
        referenceId: json["referenceId"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "message": message,
        "sentAt": sentAt,
        "subCategory": subCategory,
        "path": path,
        "buttonContent": buttonContent,
        "referenceId": referenceId,
      };
}
