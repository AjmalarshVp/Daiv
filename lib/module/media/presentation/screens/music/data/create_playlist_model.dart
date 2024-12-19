import 'dart:convert';

CreatePlaylistModel createPlaylistModelFromJson(String str) =>
    CreatePlaylistModel.fromJson(json.decode(str));

String createPlaylistModelToJson(CreatePlaylistModel data) =>
    json.encode(data.toJson());

class CreatePlaylistModel {
  int? id;
  int? userId;
  String? playlistName;
  List<dynamic>? songs;
  DateTime? createdAt;
  DateTime? updatedAt;

  CreatePlaylistModel({
    this.id,
    this.userId,
    this.playlistName,
    this.songs,
    this.createdAt,
    this.updatedAt,
  });

  factory CreatePlaylistModel.fromJson(Map<String, dynamic> json) =>
      CreatePlaylistModel(
        id: json["id"],
        userId: json["userId"],
        playlistName: json["playlistName"],
        songs: json["songs"] == null
            ? []
            : List<dynamic>.from(json["songs"]!.map((x) => x)),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "playlistName": playlistName,
        "songs": songs == null ? [] : List<dynamic>.from(songs!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}
