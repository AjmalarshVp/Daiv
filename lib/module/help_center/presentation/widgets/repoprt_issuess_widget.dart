// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import '../../../../common_import.dart';
// import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
// import '../../../../utils/common_widgets/custom_text_widget.dart';
// import '../bloc/raised_issue_bloc.dart';
// import '../bloc/raised_issue_state.dart';
//
//
// class RaiseIssuessListWidget extends StatelessWidget {
//   final ValueChanged<int?> onReasonSelected;
//   final int? selectedReasonId;
//
//   const RaiseIssuessListWidget({
//     Key? key,
//     required this.onReasonSelected,
//     this.selectedReasonId,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final TextStyleThemeExtension textStyleExtension =
//         Theme.of(context).extension<TextStyleThemeExtension>()!;
//
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     return BlocBuilder<RaisedIssueBloc, ReportAnIssueState>(
//       builder: (context, state) {
//         if (state is RaisedIssueLoadingState) {
//           return const Center(child: Text("Loading..."));
//         } else if (state is RaisedIssueLoadedState) {
//           final raisedIssues = state.issues;
//
//           return ListView.separated(
//             separatorBuilder: (context, index) => const SizedBox(height: 10),
//             itemCount: raisedIssues.length,
//             itemBuilder: (context, i) {
//               final issue = raisedIssues[i];
//               return Align(
//                 alignment: Alignment.centerLeft, // Align to the left
//                 child: Container(
//                   margin: const EdgeInsets.all(1),
//                   child: DeleteReasonWidget(
//                       title: issue.name,
//                       value: issue.id,
//                       groupValue: selectedReasonId ??
//                           0, // Use selectedReasonId from parent
//                       onChanged: (int? selectedValue) {
//                         onReasonSelected(
//                             selectedValue); // Notify the parent widget
//                       },
//                       theme: textStyleExtension,
//                       style: textStyleExtension.regular18),
//                 ),
//               );
//             },
//           );
//         } else if (state is RaisedIssueErrorState) {
//           return Center(child: Text(state.message));
//         } else {
//           return const Center(child: Text('No reasons available.'));
//         }
//       },
//     );
//   }
// }
//
// class DeleteReasonWidget extends StatelessWidget {
//   final String title;
//   final int value;
//   final int groupValue;
//   final ValueChanged<int?> onChanged;
//   final TextStyleThemeExtension theme;
//   final TextStyle? style;
//
//   const DeleteReasonWidget({
//     Key? key,
//     required this.title,
//     required this.value,
//     required this.groupValue,
//     required this.onChanged,
//     required this.theme,
//     this.style,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//
//     return ListTile(
//       contentPadding: EdgeInsets.symmetric(horizontal: 1.w),
//       title: Padding(
//         padding: const EdgeInsets.all(1.0),
//         child: TextWidget(
//           textContent: title,
//           tStyle: GoogleFonts.manrope(
//             fontSize: 15.0,
//             fontWeight: FontWeight.w600,
//             height: 19.6 / 16.0,
//             color: const Color(0xff363B4B),
//             decoration: TextDecoration.none,
//           ),
//           tAlign: TextAlign.start,
//         ),
//       ),
//       leading: Transform.scale(
//         scale: 1.5,
//         child: Radio<int>(
//           value: value,
//           groupValue: groupValue,
//           onChanged: onChanged,
//           activeColor: const Color(0xffEC9F4F),
//         ),
//       ),
//       visualDensity: VisualDensity.compact,
//       minLeadingWidth: 0,
//     );
//   }
// }
//
//
//
//
//
//
//
