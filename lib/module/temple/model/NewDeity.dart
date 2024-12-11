import 'dart:io';

class NewDeity {
  Request request;
  File image;

  NewDeity({
    required this.request,
    required this.image,
  });

  factory NewDeity.fromJson(Map<String, dynamic> json) => NewDeity(
        request: Request.fromJson(json["request"]),
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
        "request": request.toJson(),
        "image": image,
      };
}

class Request {
  String title;
  String languageCode;

  Request({
    required this.title,
    required this.languageCode,
  });

  factory Request.fromJson(Map<String, dynamic> json) => Request(
        title: json["title"],
        languageCode: json["languageCode"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "languageCode": languageCode,
      };
}
