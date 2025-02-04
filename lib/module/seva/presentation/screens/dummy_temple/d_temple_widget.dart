// class TempleData {
//   final Map<String, List<TempleDetails>> data;
//
//   TempleData({required this.data});
//
//   factory TempleData.fromJson(Map<String, dynamic> json) {
//     return TempleData(
//       data: (json['data'] as Map<String, dynamic>)
//           .map<String, List<TempleDetails>>(
//         (key, value) => MapEntry(
//           key as String, // Explicitly cast key to String
//           (value as List<dynamic>)
//               .map((temple) =>
//                   TempleDetails.fromJson(temple as Map<String, dynamic>))
//               .toList(),
//         ),
//       ),
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'data': data.map((key, value) =>
//           MapEntry(key, value.map((temple) => temple.toJson()).toList())),
//     };
//   }
// }
//
// class TempleDetails {
//   final String name;
//   final String desc;
//   final List<String> images;
//   final String culturalDescription;
//   final String youtubeLink;
//   final String mandirWebsite;
//   final String mandirTimings;
//
//   TempleDetails({
//     required this.name,
//     required this.desc,
//     required this.images,
//     required this.culturalDescription,
//     required this.youtubeLink,
//     required this.mandirWebsite,
//     required this.mandirTimings,
//   });
//
//   factory TempleDetails.fromJson(Map<String, dynamic> json) {
//     return TempleDetails(
//       name: json['name'] as String,
//       desc: json['desc'] as String,
//       images: List<String>.from(json['images'] as List),
//       culturalDescription: json['cultural_description'] as String,
//       youtubeLink: json['youtube_link'] as String,
//       mandirWebsite: json['mandir_website'] as String,
//       mandirTimings: json['mandir_timings'] as String,
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'name': name,
//       'desc': desc,
//       'images': images,
//       'cultural_description': culturalDescription,
//       'youtube_link': youtubeLink,
//       'mandir_website': mandirWebsite,
//       'mandir_timings': mandirTimings,
//     };
//   }
// }
class TempleData {
  final Map<String, List<TempleDetails>> data;

  TempleData({required this.data});

  factory TempleData.fromJson(Map<String, dynamic> json) {
    return TempleData(
      data: (json['data'] as Map<String, dynamic>).map(
            (key, value) => MapEntry(
          key,
          (value as List<dynamic>)
              .map((temple) => TempleDetails.fromJson(temple))
              .toList(),
        ),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.map(
            (key, value) => MapEntry(
          key,
          value.map((temple) => temple.toJson()).toList(),
        ),
      ),
    };
  }
}

class TempleDetails {
  final String name;
  final String nameOfTheMandir;
  final String desc;
  final List<String> images;
  final String culturalDescription;
  final String mandirWebsite;
  final String mandirTimings;

  TempleDetails({
    required this.name,
    required this.nameOfTheMandir,
    required this.desc,
    required this.images,
    required this.culturalDescription,
    required this.mandirWebsite,
    required this.mandirTimings,
  });

  factory TempleDetails.fromJson(Map<String, dynamic> json) {
    return TempleDetails(
      name: json['name'] ?? '',
      nameOfTheMandir: json['nameofmandir'] ?? '',
      desc: json['desc'] ?? '',
      images: (json['images'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      culturalDescription: json['culturaldescription'] ?? '',
      mandirWebsite: json['mandirwebsite'] ?? '',
      mandirTimings: json['mandirtimings'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'nameofmandir': nameOfTheMandir,
      'desc': desc,
      'images': images,
      'culturaldescription': culturalDescription,
      'mandirwebsite': mandirWebsite,
      'mandirtimings': mandirTimings,
    };
  }
}
