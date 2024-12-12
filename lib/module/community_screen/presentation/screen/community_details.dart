import 'dart:ui';

import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/constants/routes_name.dart';

class CommunityDetailsScreen extends StatelessWidget {
  const CommunityDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
       automaticallyImplyLeading: false,
        title: Row(
          children: [
            IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                )),
            const CircleAvatar(
              backgroundImage: NetworkImage(
                'https://media.istockphoto.com/id/516984446/photo/varanasi-burning-grounds-at-night.jpg?s=1024x1024&w=is&k=20&c=ZM0r_bfED-_NSK8aWXFpD5S4na2CPrzFghdTwN1hW58=',
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            const Text(
              'Ganesha Community',
              style: TextStyle(color: Colors.black),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.notifications_outlined, color: Colors.grey),
        //     onPressed: () {},
        //   ),
        //   IconButton(
        //     icon: const Icon(Icons.share_outlined, color: Colors.grey),
        //     onPressed: () {},
        //   ),
        // ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: 5, // Number of cards to display
        itemBuilder: (context, index) {
          return const CommunityCard();
        },
      ),
    );
  }
}

// class CommunityCard extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     var defaultInitialReaction2 = Reaction<String>(
//         value: null,
//         icon: CustomSvgIcons(
//           icon: SvgIcons.happyEmojiIcon,
//           color: Colors.white,
//         ));
//     return Card(
//       margin: const EdgeInsets.only(bottom: 16.0),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12.0),
//       ),
//       elevation: 4,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Image with reactions
//           Stack(
//             children: [
//               ClipRRect(
//                 borderRadius: const BorderRadius.vertical(
//                   top: Radius.circular(12.0),
//                 ),
//                 child: Image.network(
//                   'https://media.istockphoto.com/id/516984446/photo/varanasi-burning-grounds-at-night.jpg?s=1024x1024&w=is&k=20&c=ZM0r_bfED-_NSK8aWXFpD5S4na2CPrzFghdTwN1hW58=',
//                   // Replace with the actual image URL
//                   height: 300,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               Positioned(
//                 bottom: 0,
//                 right: 0,
//                 left: 0,
//                 child: ClipRRect(
//                   borderRadius: const BorderRadius.only(
//                       topRight: Radius.circular(15.0),
//                       topLeft: Radius.circular(15.0)),
//                   child: BackdropFilter(
//                     filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // (
//
//                     child: Container(
//                       height: 150,
//                       decoration: const BoxDecoration(
//                           borderRadius: BorderRadius.vertical(
//                             top: Radius.circular(42.0),
//                           ),
//                           ),
//                       child: Padding(
//                         padding: const EdgeInsets.only(top: 30),
//                         child: Container(
//                           color: Colors.white,
//                           height: 130,
//                           width: MediaQuery.of(context).size.width - 15,
//                           child: Padding(
//                             padding: const EdgeInsets.all(20.0),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 // Timestamp and actions
//                                 Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     const Text(
//                                       'Uploaded on 24/10/2024',
//                                       style: TextStyle(
//                                           fontSize: 12, color: Colors.grey),
//                                     ),
//                                     Row(
//                                       children: [
//                                         ReactionButton<String>(
//                                           itemSize: const Size.square(30),
//                                           onReactionChanged:
//                                               (Reaction<String>? reaction) {
//                                             if (reaction?.value == 'plus') {
//                                             } else {}
//                                           },
//                                           reactions: [
//                                             Reaction<String>(
//                                                 value: null,
//                                                 icon: CustomSvgIcons(
//                                                   icon: SvgIcons.happyEmojiIcon,
//                                                   color: Colors.red,
//                                                   // height: 60,
//                                                 )),
//                                             const Reaction<String>(
//                                                 value: null,
//                                                 icon: Icon(Icons
//                                                     .emoji_emotions_outlined)),
//                                             Reaction<String>(
//                                                 value: null,
//                                                 icon: CustomSvgIcons(
//                                                   icon: SvgIcons.happyEmojiIcon,
//                                                   color: Colors.black,
//                                                 ))
//                                           ],
//                                           placeholder: Reaction<String>(
//                                               value: null,
//                                               icon: CustomSvgIcons(
//                                                 icon: SvgIcons.happyEmojiIcon,
//                                                 color: Colors.black,
//                                                 // height: 60,
//                                               )),
//                                           selectedReaction: Reaction<String>(
//                                               value: null,
//                                               icon: CustomSvgIcons(
//                                                 icon: SvgIcons.happyEmojiIcon,
//                                                 color: Colors.black,
//                                                 // height: 60,
//                                               )),
//                                         ),
//                                         const SizedBox(width: 4),
//                                         const Text('12k',
//                                             style:
//                                                 TextStyle(color: Colors.black)),
//                                         const SizedBox(width: 16),
//                                         CustomSvgIcons(
//                                           icon: SvgIcons.shareIcon,
//                                           color: Colors.black,
//                                           // height: 60,
//                                         )
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Container(
//                                   width: MediaQuery.of(context).size.width - 50,
//                                   child: const Text(
//                                     'We are thrilled to invite you to join us for our Annual Diwali ',
//                                     style: TextStyle(fontSize: 14, height: 1.5),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               )
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

class CommunityCard extends StatelessWidget {
  const CommunityCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        context.push(Routes.communityInfo);
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 16.0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        elevation: 4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stack for the image and the frosted curved effect
            Stack(
              children: [
                // Background Image
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12.0),
                  ),
                  child: Image.network(
                    'https://media.istockphoto.com/id/516984446/photo/varanasi-burning-grounds-at-night.jpg?s=1024x1024&w=is&k=20&c=ZM0r_bfED-_NSK8aWXFpD5S4na2CPrzFghdTwN1hW58=',
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                // Custom curved glass effect
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: ClipPath(
                    clipper: CurvedGlassClipper(),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
                      child: Container(
                        height: 60,
                        color:
                            Colors.white.withOpacity(0.3), // Glass effect color
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Content below the curved section
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Timestamp and actions
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Uploaded on 24/10/2024',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      Row(
                        children: [
                          Icon(Icons.emoji_emotions_outlined,
                              color: Colors.black),
                          SizedBox(width: 4),
                          Text('12k', style: TextStyle(color: Colors.black)),
                          SizedBox(width: 16),
                          Icon(Icons.share, color: Colors.black),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'We are thrilled to invite you to join us for our Annual Diwali Festival at Sri Radha Krishna Temple on Saturday.',
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CurvedGlassClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    // Start from the top-left corner
    path.lineTo(0, size.height - 40);

    // Asymmetric curve: adjust control points for smoother curve
    path.quadraticBezierTo(
      size.width * 0.5, // Control point X
      size.height + 40, // Control point Y (push this higher for smoothness)
      size.width, // End point X
      size.height - 40, // End point Y
    );

    // Line to the top-right corner
    path.lineTo(size.width, 0);

    // Close the path to complete the shape
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true; // Ensures re-clipping on updates
  }
}
