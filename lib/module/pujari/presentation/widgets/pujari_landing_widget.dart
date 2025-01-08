// import 'package:daiv/module/pujari/presentation/arguments/puja_list_args.dart';
// import 'package:daiv/utils/common_widgets/common_border.dart';
// import 'package:daiv/utils/constants/routes_name.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
//
// class PujariLandingWidget extends StatefulWidget {
//   final String title;
//   final String firstImage;
//   final String secondImage;
//   final String firstButtonLabel;
//   final String secondButtonLabel;
//
//   PujariLandingWidget({
//     super.key,
//     required this.title,
//     required this.firstImage,
//     required this.secondImage,
//     required this.firstButtonLabel,
//     required this.secondButtonLabel,
//   });
//
//   @override
//   _PujariLandingWidgetState createState() => _PujariLandingWidgetState();
// }
//
// class _PujariLandingWidgetState extends State<PujariLandingWidget> {
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 widget.title,
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               GestureDetector(
//                 onTap: () {
//                   context.push(Routes.pujariListLandingScreen,
//                       extra: PujaListArgs(
//                         categoryName: widget.title, id: null,
//                       ));
//                 },
//                 child: const Text(
//                   'See more',
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                     decoration: TextDecoration.underline,
//                     decorationColor: Color(0xFFFFA06329),
//                     color: Color(0xFFFFA06329),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Container(
//                       color: Colors.white,
//                       child: CustomPaint(
//                         painter: GradientBorderPainter(),
//                         child: Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: Container(
//                             height: 190,
//                             width: 150,
//                             decoration: BoxDecoration(
//                               image: DecorationImage(
//                                 image: AssetImage(widget.firstImage),
//                                 fit: BoxFit.contain,
//                               ),
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Expanded(child: Container()),
//                                 Padding(
//                                   padding:
//                                       const EdgeInsets.symmetric(vertical: 8.0),
//                                   child: ElevatedButton(
//                                     onPressed: () {
//                                       print(
//                                           "${widget.secondButtonLabel} pressed");
//                                     },
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: Colors.white,
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(12),
//                                       ),
//                                       elevation: 34, // Drop shadow
//                                       shadowColor:
//                                           Colors.black.withOpacity(0.5),
//                                     ),
//                                     child: Text(
//                                       widget.secondButtonLabel,
//                                       style: const TextStyle(
//                                         color: Colors.black,
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w700,
//                                         fontFamily: 'Manrope',
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 10),
//                   ],
//                 ),
//               ),
//               SizedBox(width: 10),
//               // Second image and button
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Container(
//                       color: Colors.white,
//                       child: CustomPaint(
//                         painter: GradientBorderPainter(),
//                         child: Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: Container(
//                             height: 190,
//                             width: 150,
//                             decoration: BoxDecoration(
//                               image: DecorationImage(
//                                 image: AssetImage(widget.secondImage),
//                                 fit: BoxFit.contain,
//                               ),
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Expanded(child: Container()),
//                                 Padding(
//                                   padding:
//                                       const EdgeInsets.symmetric(vertical: 8.0),
//                                   child: ElevatedButton(
//                                     onPressed: () {
//                                       print(
//                                           "${widget.firstButtonLabel} pressed");
//                                     },
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: Colors.white,
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(12),
//                                       ),
//                                       elevation: 34, // Drop shadow
//                                       shadowColor:
//                                           Colors.black.withOpacity(0.5),
//                                     ),
//                                     child: Text(
//                                       widget.firstButtonLabel,
//                                       style: const TextStyle(
//                                         color: Colors.black,
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w700,
//                                         fontFamily: 'Manrope',
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 10),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
