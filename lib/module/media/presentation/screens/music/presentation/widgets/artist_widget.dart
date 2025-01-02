// import 'package:flutter/material.dart';
// import '../../data/artist_model.dart';
//
// class ArtistWidget extends StatefulWidget {
//   final List<ArtistModel> artistList;
//
//   const ArtistWidget({Key? key, required this.artistList}) : super(key: key);
//
//   @override
//   State<ArtistWidget> createState() => _ArtistWidgetState();
// }
//
// class _ArtistWidgetState extends State<ArtistWidget> {
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(12.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 children: [
//                   Image.asset(
//                     "assets/png/Group 3.png", // Adjust path if needed
//                     width: 20,
//                     height: 20,
//                     fit: BoxFit.cover,
//                   ),
//                   const SizedBox(width: 12),
//                   const Text(
//                     "Popular Artists",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                 ],
//               ),
//               const Text(
//                 "Show More",
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: Colors.brown,
//                   decoration: TextDecoration.underline,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           SizedBox(
//             height: 120, // Set a fixed height for the ListView to prevent overflow
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: widget.artistList.length,
//               itemBuilder: (context, index) {
//                 return _buildArtistContainer(widget.artistList[index]);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildArtistContainer(ArtistModel artist) {
//     return Container(
//       margin: const EdgeInsets.only(right: 12.0),
//       width: 120,
//       height: 120,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(8),
//         image: DecorationImage(
//           image: AssetImage(artist.imagePath),
//           fit: BoxFit.cover,
//         ),
//       ),
//       child: Stack(
//         children: [
//           Positioned(
//             bottom: 8,
//             left: 8,
//             child: Text(
//               artist.artistname,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//                 fontSize: 14,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
