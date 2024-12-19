// import 'package:daiv/module/book_screen/presentation/screen/arguments/book_read_screen_args.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
//
// import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
// import '../../../../utils/constants/routes_name.dart';
//
// class BookIndexWidget extends StatefulWidget {
//   const BookIndexWidget(
//       {super.key, required this.chapterTitle, required this.chapterNumber});
//   final String chapterTitle;
//   final int chapterNumber;
//
//   @override
//   State<BookIndexWidget> createState() => _BookIndexWidgetState();
// }
//
// class _BookIndexWidgetState extends State<BookIndexWidget> {
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     return SafeArea(
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Center(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Table of Content Text
//               const Text(
//                 'Table of Content',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                 ),
//               ),
//               const SizedBox(height: 16),
//               GestureDetector(
//                 onTap: () {
//                   context.push(Routes.bookReadScreen,
//                       extra: BookReadScreenArgs(
//                           chapterName: 'The Melancholy of Arjuna',
//                           bookName: 'Bhagavad Gita'));
//                 },
//                 child: Container(
//                   width: 343,
//                   height: 72,
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                       color: const Color(0xFF1E1E1E),
//                       width: 1,
//                     ),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: const Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Chapter 01',
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 16,
//                             ),
//                           ),
//                           SizedBox(height: 4),
//                           Text(
//                             'The Melancholy of Arjuna',
//                             style: TextStyle(fontSize: 14),
//                           ),
//                         ],
//                       ),
//                       Text(
//                         'Page 05',
//                         style: TextStyle(fontSize: 14),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Container(
//                 width: 343,
//                 height: 72,
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   border: Border.all(
//                     color: const Color(0xFF1E1E1E),
//                     width: 1,
//                   ),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: const Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Chapter 02',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 16,
//                           ),
//                         ),
//                         SizedBox(height: 4),
//                         Text(
//                           'The Melancholy of Arjuna',
//                           style: TextStyle(fontSize: 14),
//                         ),
//                       ],
//                     ),
//                     Text(
//                       'Page 05',
//                       style: TextStyle(fontSize: 14),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Container(
//                 width: 343,
//                 height: 72,
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   border: Border.all(
//                     color: const Color(0xFF1E1E1E),
//                     width: 1,
//                   ),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: const Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Chapter 03',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 16,
//                           ),
//                         ),
//                         SizedBox(height: 4),
//                         Text(
//                           'The Melancholy of Arjuna',
//                           style: TextStyle(fontSize: 14),
//                         ),
//                       ],
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         Text(
//                           'Continue Reading',
//                           style: TextStyle(
//                             fontSize: 14,
//                             decoration: TextDecoration.underline,
//                             color: Colors.brown,
//                           ),
//                         ),
//                         SizedBox(height: 4),
//                         Text(
//                           'Page 05',
//                           style: TextStyle(fontSize: 14),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
