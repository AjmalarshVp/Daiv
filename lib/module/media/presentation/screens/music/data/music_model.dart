class GetArtistAlbumByIdModel {
  int id;
  String name;
  int year;
  String thumbnailUrl;
  List<Song> songs;
  int createdBy;
  DateTime createdAt;
  DateTime updatedAt;
  bool active;
  bool playlist;

  GetArtistAlbumByIdModel({
    required this.id,
    required this.name,
    required this.year,
    required this.thumbnailUrl,
    required this.songs,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.active,
    required this.playlist,
  });

  factory GetArtistAlbumByIdModel.fromJson(Map<String, dynamic> json) =>
      GetArtistAlbumByIdModel(
        id: json["id"],
        name: json["name"],
        year: json["year"],
        thumbnailUrl: json["thumbnailUrl"],
        songs: List<Song>.from(json["songs"].map((x) => Song.fromJson(x))),
        createdBy: json["createdBy"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        active: json["active"],
        playlist: json["playlist"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "year": year,
    "thumbnailUrl": thumbnailUrl,
    "songs": List<dynamic>.from(songs.map((x) => x.toJson())),
    "createdBy": createdBy,
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "active": active,
    "playlist": playlist,
  };
}

class Song {
  int id;
  String title;
  String thumbnailUrl;
  String songUrl;
  dynamic karaokeUrl;
  String albumThumbnailUrl;
  String albumName;
  String artistName;
  String artistThumbnailUrl;
  int songDuration;
  int createdBy;
  DateTime createdAt;
  DateTime updatedAt;
  bool active;

  Song({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.songUrl,
    required this.karaokeUrl,
    required this.albumThumbnailUrl,
    required this.albumName,
    required this.artistName,
    required this.artistThumbnailUrl,
    required this.songDuration,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.active,
  });

  factory Song.fromJson(Map<String, dynamic> json) => Song(
    id: json["id"],
    title: json["title"],
    thumbnailUrl: json["thumbnailUrl"],
    songUrl: json["songUrl"],
    karaokeUrl: json["karaokeUrl"],
    albumThumbnailUrl: json["albumThumbnailUrl"],
    albumName: json["albumName"],
    artistName: json["artistName"],
    artistThumbnailUrl: json["artistThumbnailUrl"],
    songDuration: json["songDuration"],
    createdBy: json["createdBy"],
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    active: json["active"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "thumbnailUrl": thumbnailUrl,
    "songUrl": songUrl,
    "karaokeUrl": karaokeUrl,
    "albumThumbnailUrl": albumThumbnailUrl,
    "albumName": albumName,
    "artistName": artistName,
    "artistThumbnailUrl": artistThumbnailUrl,
    "songDuration": songDuration,
    "createdBy": createdBy,
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "active": active,
  };
}
