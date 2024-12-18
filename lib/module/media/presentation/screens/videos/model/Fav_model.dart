class FavModel {
  bool success;
  String message;

  FavModel({
    required this.success,
    required this.message,
  });

  factory FavModel.fromJson(Map<String, dynamic> json) => FavModel(
        success: json["success"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
      };
}
