// import '../../../../common_import.dart';
// import '../../data/models/astro_event_calender_model.dart';
//
// class CalendarText extends StatelessWidget {
//   final String Function(EventContent content) textExtractor;
//   final TextStyle? style;
//   final String defaultMessage;
//   final List<EventContent> data;
//
//   const CalendarText({
//     super.key,
//     required this.textExtractor,
//     this.style,
//     this.defaultMessage = 'No calendar events available.',
//     required this.data,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     print("AstroCalendarLoadedState triggered");
//
//     final contentList = data;
//
//     // Ensure contentList is not empty and eventName is available
//     if (contentList.isEmpty ||
//         contentList.every((content) =>
//             content.eventName == null || content.eventName!.isEmpty)) {
//       return Text(
//         'No events for selected date',
//         style: style,
//         softWrap: true,
//       );
//     }
//
//     // Return the ListView.builder for displaying events
//     return ListView.builder(
//       shrinkWrap: true,
//       itemCount: contentList.length,
//       itemBuilder: (context, index) {
//         return Text(
//           textExtractor(contentList[index]),
//           style: style,
//           softWrap: true,
//         );
//       },
//     );
//   }
// }
