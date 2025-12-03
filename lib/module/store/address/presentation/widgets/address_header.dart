// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:flutter/material.dart';
//
// class AddressHeaderWidget extends StatelessWidget {
//   final String title;
//   final String actionText;
//   final VoidCallback? onActionTap;
//   final TextStyle? titleStyle;
//   final TextStyle? actionTextStyle;
//   final bool? isGrey;
//
//   const AddressHeaderWidget({
//     super.key,
//     required this.title,
//     required this.actionText,
//     this.onActionTap,
//     this.titleStyle,
//     this.actionTextStyle,
//     this.isGrey = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         // Title Text (e.g., "Shipping Address")
//         Text(
//           title,
//           style: titleStyle ??
//               (isGrey!
//                   ? Theme.of(context)
//                       .extension<TextStyleThemeExtension>()!
//                       .mediumGrey16!
//                       .copyWith(
//                         fontSize: 15,
//                         color: const Color(0xff8D8E9F),
//                       )
//                   : Theme.of(context)
//                       .extension<TextStyleThemeExtension>()!
//                       .medium20!
//                       .copyWith(
//                           fontSize: 15)), // Default style if none is provided
//         ),
//         // Action Text (e.g., "Change")
//         GestureDetector(
//           onTap: onActionTap, // Trigger action on tap
//           child: Text(actionText,
//               style: actionTextStyle ??
//                   Theme.of(context)
//                       .extension<TextStyleThemeExtension>()!
//                       .medium20!
//                       .copyWith(
//                           fontSize: 15,
//                           color: isGrey!
//                               ? const Color(0xff8D8E9F)
//                               : Colors.white) // Default action text style
//               ),
//         ),
//       ],
//     );
//   }
// }
