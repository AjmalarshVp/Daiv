import 'dart:convert';
import 'package:flutter/material.dart';

class TempleData {
  final Map<String, List<TempleDetails>> data;

  TempleData({required this.data});

  factory TempleData.fromJson(Map<String, dynamic> json) {
    return TempleData(
      data: (json['data'] as Map<String, dynamic>)
          .map<String, List<TempleDetails>>(
        (key, value) => MapEntry(
          key as String, // Explicitly cast key to String
          (value as List<dynamic>)
              .map((temple) =>
                  TempleDetails.fromJson(temple as Map<String, dynamic>))
              .toList(),
        ),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.map((key, value) =>
          MapEntry(key, value.map((temple) => temple.toJson()).toList())),
    };
  }
}

class TempleDetails {
  final String name;
  final String desc;
  final List<String> images;
  final String culturalDescription;
  final String youtubeLink;
  final String mandirWebsite;
  final String mandirTimings;

  TempleDetails({
    required this.name,
    required this.desc,
    required this.images,
    required this.culturalDescription,
    required this.youtubeLink,
    required this.mandirWebsite,
    required this.mandirTimings,
  });

  factory TempleDetails.fromJson(Map<String, dynamic> json) {
    return TempleDetails(
      name: json['name'] as String,
      desc: json['desc'] as String,
      images: List<String>.from(json['images'] as List),
      culturalDescription: json['cultural_description'] as String,
      youtubeLink: json['youtube_link'] as String,
      mandirWebsite: json['mandir_website'] as String,
      mandirTimings: json['mandir_timings'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'desc': desc,
      'images': images,
      'cultural_description': culturalDescription,
      'youtube_link': youtubeLink,
      'mandir_website': mandirWebsite,
      'mandir_timings': mandirTimings,
    };
  }
}
//
// class DTempleExploreWidget extends StatelessWidget {
//   final TempleData templeData;
//   final String language;
//
//   const DTempleExploreWidget(
//       {required this.templeData, required this.language, Key? key})
//       : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     // Fallback to English if the requested language isn't available
//     final temples = templeData.data[language] ?? templeData.data['en'] ?? [];
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(title: const Text("Temples")),
//       body: temples.isNotEmpty
//           ? ListView.builder(
//               itemCount: temples.length,
//               itemBuilder: (context, index) {
//                 final temple = temples[index];
//                 return Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(temple.name,
//                           style: const TextStyle(
//                               fontSize: 22, fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 10),
//                       Text(temple.desc, style: const TextStyle(fontSize: 18)),
//                       const SizedBox(height: 10),
//                       // Display first image or show a placeholder
//                       temple.images.isNotEmpty
//                           ? Image.asset(
//                               temple.images.first,
//                               height: 200,
//                               fit: BoxFit.cover,
//                               errorBuilder: (context, error, stackTrace) {
//                                 return Container(
//                                   height: 200,
//                                   color: Colors.grey[300],
//                                   child: const Center(
//                                       child: Text("Image Not Available")),
//                                 );
//                               },
//                             )
//                           : Container(
//                               height: 200,
//                               color: Colors.grey[300],
//                               child: const Center(
//                                   child: Text("No Images Available")),
//                             ),
//                       const SizedBox(height: 10),
//                       const Text("Cultural Description:",
//                           style: TextStyle(fontWeight: FontWeight.bold)),
//                       Text(temple.culturalDescription),
//                       const SizedBox(height: 10),
//                       Text("Timings: ${temple.mandirTimings}"),
//                       const SizedBox(height: 10),
//                       Text("Website: ${temple.mandirWebsite}"),
//                       const Divider(),
//                     ],
//                   ),
//                 );
//               },
//             )
//           : const Center(
//               child: Text("No temple data available for selected language")),
//     );
//   }
// }
