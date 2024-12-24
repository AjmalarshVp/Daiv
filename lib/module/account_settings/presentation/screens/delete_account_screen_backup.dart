// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
// import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
// import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
// import 'package:daiv/utils/common_widgets/custom_button.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/common_widgets/custom_text_field.dart';
// import 'package:daiv/utils/constants/assets_path.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter/material.dart';
//
// class DeleteAccountScreen extends StatefulWidget {
//   const DeleteAccountScreen({super.key});
//
//   @override
//   State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
// }
//
// class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
//   int selectedRadio = -1;
//   final _reasonController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     final size = MediaQuery.sizeOf(context);
//     return CustomScaffold(
//       appBar: CustomAppBar(
//         title: 'Delete Account',
//       ),
//       body: SafeArea(
//         child: Stack(
//           children: [
//             Image.asset(
//               AssetsPath.signUpCover,
//               fit: BoxFit.cover,
//               width: double.maxFinite,
//               height: size.height,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(
//                 8.0,
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Please select a reason',
//                     style: style.bold16,
//                   ),
//                   10.hGap,
//                   DeleteReasonWidget(
//                     theme: theme,
//                     style: style,
//                     title: 'Protect personal data from breaches',
//                     groupValue: selectedRadio,
//                     value: 0,
//                     onChanged: (val) {
//                       setState(() {
//                         selectedRadio = val ?? 0;
//                       });
//                     },
//                   ),
//                   DeleteReasonWidget(
//                     theme: theme,
//                     style: style,
//                     title: 'Reduce digital footprint',
//                     groupValue: selectedRadio,
//                     value: 1,
//                     onChanged: (val) {
//                       setState(() {
//                         selectedRadio = val ?? 1;
//                       });
//                     },
//                   ),
//                   DeleteReasonWidget(
//                     theme: theme,
//                     style: style,
//                     title: 'Avoid unnecessary notifications',
//                     groupValue: selectedRadio,
//                     value: 2,
//                     onChanged: (val) {
//                       setState(() {
//                         selectedRadio = val ?? 2;
//                       });
//                     },
//                   ),
//                   DeleteReasonWidget(
//                     theme: theme,
//                     style: style,
//                     title: 'Simplify online presence',
//                     groupValue: selectedRadio,
//                     value: 3,
//                     onChanged: (val) {
//                       setState(() {
//                         selectedRadio = val ?? 3;
//                       });
//                     },
//                   ),
//                   DeleteReasonWidget(
//                     theme: theme,
//                     style: style,
//                     title: 'Limit data tracking',
//                     value: 4,
//                     groupValue: selectedRadio,
//                     onChanged: (val) {
//                       setState(() {
//                         selectedRadio = val ?? 4;
//                       });
//                     },
//                   ),
//                   DeleteReasonWidget(
//                     theme: theme,
//                     style: style,
//                     title: 'Other',
//                     groupValue: selectedRadio,
//                     value: 5,
//                     onChanged: (val) {
//                       setState(() {
//                         selectedRadio = val ?? 5;
//                       });
//                     },
//                   ),
//                   5.hGap,
//                   Visibility(
//                     visible: selectedRadio == 5,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Reason*',
//                           style: style.medium14,
//                         ),
//                         Row(
//                           children: [
//                             Expanded(
//                               child: CustomTextFormField(
//                                 textEditingController: _reasonController,
//                                 maxLength: 4,
//                                 height: 100.h,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                   const Spacer(),
//                   CommonElevatedButton(
//                     label: 'Submit',
//                     onPressed: () {
//                       showModalBottomSheet(
//                         context: context,
//                         builder: (ctx) => CustomBottomSheetContent(
//                           height: 140,
//                           outerPadding: EdgeInsets.zero,
//                           widget: Column(
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.check_circle_outline,
//                                     color: Colors.green,
//                                   ),
//                                   Text('Deleting'),
//                                 ],
//                               ),
//                               15.hGap,
//                               Text(
//                                 'Your account will be deleted after\n 1 week & you will be logged out permenantly\n from your account',
//                                 textAlign: TextAlign.center,
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class DeleteReasonWidget extends StatelessWidget {
//   const DeleteReasonWidget({
//     super.key,
//     required this.theme,
//     required this.style,
//     required this.title,
//     this.value = 0,
//     this.groupValue = 0,
//     this.onChanged,
//   });
//
//   final ThemeData theme;
//   final TextStyleThemeExtension style;
//   final String title;
//   final int groupValue;
//   final int value;
//   final void Function(int?)? onChanged;
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: RadioListTile<int>(
//             activeColor: theme.primaryColor,
//             value: value,
//             groupValue: groupValue,
//             onChanged: onChanged,
//             title: Text(
//               title,
//               style: style.semiBold14,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
