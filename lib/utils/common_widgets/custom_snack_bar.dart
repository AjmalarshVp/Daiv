// // import 'package:flutter/material.dart';
// //
// // class CustomSnackBar {
// //   CustomSnackBar({required this.context, required this.message});
// //
// //   final BuildContext context;
// //   final String message;
// //
// //   ScaffoldMessengerState get _messenger =>
// //       ScaffoldMessenger.maybeOf(context) ??
// //           ScaffoldMessenger.of(
// //             Navigator.of(context, rootNavigator: true).context,
// //           );
// //
// //   void showSuccess() {
// //     _messenger.removeCurrentSnackBar();
// //     _messenger.showSnackBar(
// //       _buildSnackBar(
// //         message: message,
// //         icon: Icons.check_circle_outline_sharp,
// //         color: Colors.green,
// //         duration: const Duration(seconds: 2),
// //       ),
// //     );
// //   }
// //
// //   void showWarning() {
// //     _messenger.showSnackBar(
// //       _buildSnackBar(
// //         message: message,
// //         icon: Icons.warning_rounded,
// //         color: Colors.brown,
// //         duration: const Duration(seconds: 3),
// //       ),
// //     );
// //   }
// //
// //   void showError() {
// //     _messenger.showSnackBar(
// //       _buildSnackBar(
// //         message: message,
// //         icon: Icons.cancel_outlined,
// //         color: Colors.red,
// //         duration: const Duration(seconds: 3),
// //       ),
// //     );
// //   }
// //
// //   SnackBar _buildSnackBar({
// //     required String message,
// //     required IconData icon,
// //     required Color color,
// //     required Duration duration,
// //   }) {
// //     return SnackBar(
// //       content: IntrinsicHeight(
// //         child: Row(
// //           children: [
// //             Container(width: 8, color: color),
// //             const SizedBox(width: 10),
// //             Icon(icon, color: color),
// //             const SizedBox(width: 10),
// //             Flexible(
// //               child: Padding(
// //                 padding: const EdgeInsets.symmetric(vertical: 10),
// //                 child: Text(
// //                   message,
// //                   style: const TextStyle(color: Colors.black),
// //                   textAlign: TextAlign.start,
// //                 ),
// //               ),
// //             ),
// //             const SizedBox(width: 10),
// //           ],
// //         ),
// //       ),
// //       padding: const EdgeInsets.symmetric(horizontal: 0),
// //       backgroundColor: Colors.white,
// //       behavior: SnackBarBehavior.floating,
// //       duration: duration,
// //     );
// //   }
// // }
//
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import 'custom_svg_icons.dart';
//
// class CustomSnackBar {
//   CustomSnackBar({required this.context, required this.message});
//
//   final BuildContext context;
//   final String message;
//
//   Future<void> showSuccess() async {
//     ScaffoldMessenger.of(context).removeCurrentSnackBar();
//     final controller = ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(
//                 Icons.check_circle_outline_sharp,
//               ),
//               10.wGap,
//               Flexible(
//                 child: Text(
//                   message,
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontFamily: GoogleFonts.redHatDisplay().fontFamily,
//                       fontWeight: FontWeight.w500,
//                       fontSize: 17),
//                   overflow: TextOverflow.ellipsis,
//                   maxLines: 3,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         margin: const EdgeInsets.only(left: 0, right: 0, bottom: 100),
//         backgroundColor: const Color(0xff17171F),
//         behavior: SnackBarBehavior.floating,
//         duration: const Duration(milliseconds: 2000),
//       ),
//     );
//     await controller.closed;
//   }
//
//   void showWarning() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(
//                 Icons.warning_rounded,
//               ),
//               10.wGap,
//               Flexible(
//                 child: Text(
//                   message,
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontFamily: GoogleFonts.redHatDisplay().fontFamily,
//                       fontWeight: FontWeight.w500,
//                       fontSize: 17),
//                   overflow: TextOverflow.ellipsis,
//                   maxLines: 3,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         margin: const EdgeInsets.only(left: 0, right: 0, bottom: 100),
//         backgroundColor: const Color(0xff17171F),
//         behavior: SnackBarBehavior.floating,
//         duration: const Duration(milliseconds: 2000),
//       ),
//     );
//   }
//
//   void showError() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(
//                 Icons.cancel_outlined,
//               ),
//               10.wGap,
//               Flexible(
//                 child: Text(
//                   message,
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontFamily: GoogleFonts.redHatDisplay().fontFamily,
//                       fontWeight: FontWeight.w500,
//                       fontSize: 17),
//                   overflow: TextOverflow.ellipsis,
//                   maxLines: 3,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         margin: const EdgeInsets.only(left: 0, right: 0, bottom: 100),
//         backgroundColor: const Color(0xff17171F),
//         behavior: SnackBarBehavior.floating,
//         duration: const Duration(milliseconds: 2000),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomSnackBar {
  CustomSnackBar({
    required this.context,
    required this.message,
  });

  final BuildContext context;
  final String message;

  Future<void> showSuccess() async {
    _showSnackBar(
      icon: Icons.check_circle_outline_rounded,
      iconColor: Colors.greenAccent,
    );
  }

  void showWarning() {
    _showSnackBar(
      icon: Icons.warning_amber_rounded,
      iconColor: Colors.amberAccent,
    );
  }

  void showError() {
    _showSnackBar(
      icon: Icons.cancel_outlined,
      iconColor: Colors.redAccent,
    );
  }

  void _showSnackBar({
    required IconData icon,
    required Color iconColor,
  }) {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        elevation: 8,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
        backgroundColor: const Color(0xffFA6D00),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        duration: const Duration(milliseconds: 2500),
        content: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            children: [
              Icon(icon, color: iconColor, size: 24),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: GoogleFonts.redHatDisplay().fontFamily,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
