import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_bloc.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_state.dart';
import 'package:daiv/module/astro/presentation/widgets/panchang_text_widget.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../core/network/network_service.dart';
import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../domain/astro_repository_impl.dart';
import '../bloc/astro_event.dart';
import 'calender_text_widget.dart';

class CalenderWidget extends StatefulWidget {
  const CalenderWidget({super.key});

  @override
  State<CalenderWidget> createState() => _CalenderWidgetState();
}

class _CalenderWidgetState extends State<CalenderWidget> {
  late AstroBloc _astroBloc;
  late AstroBloc _astroBlocCalander;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  DateTime today = DateTime.now();
  String selectCalenderDate = '';
  String todayCalenderDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

  // @override
  // void initState() {
  //   _astroBloc =
  //       AstroBloc(astroRepository: AstroRepositoryImpl(NetworkService()))
  //         ..add(FetchAstroCalendarEvent(selectCalenderDate));
  //
  //
  //   _astroBlocCalander = AstroBloc(astroRepository: AstroRepositoryImpl(NetworkService()))
  //     ..add(FetchAstroCalendarDatesEvent(todayCalenderDate));
  //   super.initState();
  // }

  @override
  void initState() {
    final astroRepository = AstroRepositoryImpl(NetworkService());

    _astroBloc = AstroBloc(astroRepository: astroRepository)
      ..add(FetchAstroCalendarEvent(selectCalenderDate));

    _astroBlocCalander = AstroBloc(astroRepository: astroRepository)
      ..add(FetchAstroCalendarDatesEvent(todayCalenderDate));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);

    return SingleChildScrollView(
      child: Column(
        children: [
          // BlocProvider(
          //   create: (context) => _astroBloc,
          //   child: BlocBuilder<AstroBloc, AstroState>(
          //     builder: (context, state) {
          //       // Initialize markedDays as an empty list until data is loaded
          //       List<DateTime> markedDays = [];
          //
          //       if (state is AstroCalendarLoadedState) {
          //         // Map events to markedDays only when the data is loaded
          //         markedDays = state.calendar.content.map((event) {
          //           return DateTime.parse(event.date);
          //         }).toList();
          //       }
          //
          //       return Container(
          //         height: size.height * 0.45,
          //         width: double.maxFinite,
          //         padding: const EdgeInsets.all(10),
          //         decoration: BoxDecoration(
          //           borderRadius: BorderRadius.circular(14),
          //           color: Colors.white,
          //           boxShadow: [
          //             BoxShadow(
          //               color: const Color(0xFF000000).withOpacity(0.14),
          //               blurRadius: 3,
          //               spreadRadius: 1,
          //               offset: const Offset(0, 5),
          //             ),
          //           ],
          //         ),
          //         child: TableCalendar(
          //           firstDay: DateTime(2020),
          //           lastDay: DateTime(2030),
          //           focusedDay: _focusedDay,
          //           selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
          //           onDaySelected: (selectedDay, focusedDay) {
          //             setState(() {
          //               _selectedDay = selectedDay;
          //               _focusedDay = focusedDay;
          //             });
          //
          //             String formattedDate =
          //                 DateFormat('yyyy-MM-dd').format(selectedDay);
          //             print("Fetching calendar date: $formattedDate");
          //
          //             _astroBloc.add(FetchAstroCalendarEvent(formattedDate));
          //           },
          //                              calendarStyle: CalendarStyle(
          //             defaultTextStyle: const TextStyle(
          //               color: Colors.black,
          //               fontSize: 16,
          //             ),
          //             weekendTextStyle: const TextStyle(
          //               color: Colors.black,
          //               fontSize: 16,
          //             ),
          //             todayDecoration: const BoxDecoration(
          //               shape: BoxShape.circle,
          //               color: Colors.transparent,
          //               image: DecorationImage(
          //                 fit: BoxFit.cover,
          //                 image: AssetImage(AssetsPath.currentDate), // Image path
          //               ),
          //             ),
          //             selectedDecoration: BoxDecoration(
          //               color: Colors.brown.shade100,
          //               shape: BoxShape.circle,
          //             ),
          //             markersAlignment: Alignment.bottomCenter,
          //             markerDecoration: const BoxDecoration(
          //               color: Colors.red,
          //               shape: BoxShape.circle,
          //             ),
          //           ),
          //
          //           daysOfWeekStyle: const DaysOfWeekStyle(
          //             weekendStyle: TextStyle(color: Colors.black),
          //             weekdayStyle: TextStyle(color: Colors.black),
          //           ),
          //           headerStyle: const HeaderStyle(
          //             formatButtonVisible: false,
          //             titleCentered: true,
          //             titleTextStyle: TextStyle(
          //               color: Colors.black,
          //               fontWeight: FontWeight.bold,
          //               fontSize: 20,
          //             ),
          //             leftChevronIcon:
          //                 Icon(Icons.chevron_left, color: Colors.black),
          //             rightChevronIcon:
          //                 Icon(Icons.chevron_right, color: Colors.black),
          //           ),
          //           calendarBuilders: CalendarBuilders(
          //             markerBuilder: (context, day, events) {
          //               DateTime normalizedDay =
          //                   DateTime(day.year, day.month, day.day);
          //               bool isMarked = markedDays.any((markedDay) => DateTime(
          //                       markedDay.year, markedDay.month, markedDay.day)
          //                   .isAtSameMomentAs(normalizedDay));
          //
          //               if (isMarked) {
          //                 // Print statement when a marked date is found
          //                 print("Marked date: ${normalizedDay.toLocal()}");
          //
          //                 return Positioned(
          //                   bottom: 5,
          //                   child: Container(
          //                     width: 6,
          //                     height: 6,
          //                     decoration: const BoxDecoration(
          //                       color: Colors.red,
          //                       shape: BoxShape.circle,
          //                     ),
          //                   ),
          //                 );
          //               }
          //               return null;
          //             },
          //           ),
          //         ),
          //       );
          //     },
          //   ),
          // ),
          BlocProvider(
            create: (context) => _astroBlocCalander,
            child: BlocBuilder<AstroBloc, AstroState>(
              builder: (context, state) {
                // Initialize markedDays as an empty list until data is loaded
                List<DateTime> markedDays = [];

                if (state is AstroCalendarDatesLoadedState) {
                  // Map events to markedDays only when the data is loaded
                  markedDays = state.calendar.content.map((event) {
                    return DateTime.parse(event.date);
                  }).toList();
                }

                return Container(
                  height: size.height * 0.45,
                  width: double.maxFinite,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF000000).withOpacity(0.14),
                        blurRadius: 3,
                        spreadRadius: 1,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: TableCalendar(
                    firstDay: DateTime(2020),
                    lastDay: DateTime(2030),
                    focusedDay: _focusedDay,
                    selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        _selectedDay = selectedDay;
                        _focusedDay = focusedDay;
                      });

                      String formattedDate =
                          DateFormat('yyyy-MM-dd').format(selectedDay);
                      print("Fetching calendar date: $formattedDate");

                      _astroBloc.add(FetchAstroCalendarEvent(formattedDate));
                    },
                    calendarStyle: CalendarStyle(
                      defaultTextStyle: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                      weekendTextStyle: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                      todayTextStyle: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                      todayDecoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.transparent,
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage(AssetsPath.currentDate),
                          // Image path
                        ),
                      ),
                      selectedDecoration: BoxDecoration(
                        color: Colors.brown.shade100,
                        shape: BoxShape.circle,
                      ),
                      markersAlignment: Alignment.bottomCenter,
                      markerDecoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                    daysOfWeekStyle: const DaysOfWeekStyle(
                      weekendStyle: TextStyle(color: Colors.black),
                      weekdayStyle: TextStyle(color: Colors.black),
                    ),
                    headerStyle: const HeaderStyle(
                      formatButtonVisible: false,
                      titleCentered: true,
                      titleTextStyle: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                      leftChevronIcon:
                          Icon(Icons.chevron_left, color: Colors.black),
                      rightChevronIcon:
                          Icon(Icons.chevron_right, color: Colors.black),
                    ),
                    calendarBuilders: CalendarBuilders(
                      markerBuilder: (context, day, events) {
                        DateTime normalizedDay =
                            DateTime(day.year, day.month, day.day);
                        bool isMarked = markedDays.any((markedDay) => DateTime(
                                markedDay.year, markedDay.month, markedDay.day)
                            .isAtSameMomentAs(normalizedDay));

                        if (isMarked) {
                          // Print statement when a marked date is found
                          print("Marked date: ${normalizedDay.toLocal()}");

                          return Positioned(
                            bottom: 5,
                            child: Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                          );
                        }
                        return null;
                      },
                    ),
                  ),
                );
              },
            ),
          ),
          10.hGap,
          Container(
            width: double.maxFinite,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF000000).withOpacity(0.14),
                  blurRadius: 3,
                  spreadRadius: 1,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: BlocBuilder<AstroBloc, AstroState>(
              buildWhen: (pre, cur) {
                return (cur is AstroPanchangLoadedState);
              },
              builder: (context, state) {
                if (state is AstroPanchangLoadedState) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Panchang',
                            style: style.bold18,
                          ),
                        ],
                      ),
                      10.hGap,
                      Text(
                        "Today",
                        style: style.bold14,
                      ),
                      // PanchangText(
                      //   textExtractor: (panchang) => state.panchang.date,
                      //   style: style.bold14,
                      //   defaultMessage: "",
                      // ),
                      5.hGap,
                      PanchangText(
                        textExtractor: (panchang) => state.panchang.paksha,
                        style: style.regular14?.copyWith(
                          color: theme.primaryColor,
                        ),
                        defaultMessage: "",
                      ),
                      10.hGap,
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: Colors.white,
                                border: Border.all(
                                  color: theme.disabledColor.withOpacity(0.3),
                                ),
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.center,
                                  colors: [
                                    const Color(0xFF63FF14).withOpacity(0.1),
                                    Colors.white.withOpacity(0.1),
                                  ],
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Shubh Muhurat',
                                    style: style.bold14?.copyWith(
                                      color: const Color(0xFF009945),
                                    ),
                                  ),
                                  7.hGap,
                                  PanchangText(
                                    textExtractor: (panchang) {
                                      final start =
                                          panchang.amritKaal?.start ?? "";
                                      final end = panchang.amritKaal?.end ?? "";

                                      // Helper function to format time without seconds
                                      String formatTime(String time) {
                                        if (time.isEmpty) return "";
                                        try {
                                          final parsedTime =
                                              DateFormat("hh:mm:ss a").parse(
                                                  time); // Parse time with seconds
                                          return DateFormat("hh:mm a").format(
                                              parsedTime); // Format without seconds
                                        } catch (e) {
                                          return time; // Return the original if parsing fails
                                        }
                                      }

                                      final formattedStart = formatTime(start);
                                      final formattedEnd = formatTime(end);

                                      return (formattedStart.isNotEmpty &&
                                              formattedEnd.isNotEmpty)
                                          ? "$formattedStart - $formattedEnd" // Add "-" between start and end
                                          : formattedStart.isNotEmpty
                                              ? formattedStart
                                              : formattedEnd;
                                    },
                                    style: style.regularGrey14,
                                    defaultMessage: "",
                                  )
                                ],
                              ),
                            ),
                          ),
                          10.wGap,
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: Colors.white,
                                border: Border.all(
                                  color: theme.disabledColor.withOpacity(0.3),
                                ),
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.center,
                                  colors: [
                                    Colors.red.withOpacity(0.1),
                                    Colors.white.withOpacity(0.1),
                                  ],
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Rahu Kaal',
                                    style: style.bold14?.copyWith(
                                      color: Colors.red,
                                    ),
                                  ),
                                  7.hGap,
                                  PanchangText(
                                    textExtractor: (panchang) {
                                      final rahuKaal = panchang.rahuKaal ?? "";
                                      return rahuKaal
                                          .replaceAll("to", "-")
                                          .trim();
                                    },
                                    style: style.regularGrey14,
                                    defaultMessage: "",
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          ),
          10.hGap,
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: theme.primaryColor.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 9,
                    ),
                  ],
                ),
                child: CustomSvgIcons(
                  icon: SvgIcons.layerIcon,
                  height: 65,
                ),
              ),
              Text(
                _selectedDay != null
                    ? (_selectedDay!.year == today.year &&
                            _selectedDay!.month == today.month &&
                            _selectedDay!.day == today.day
                        ? 'Today\'s Events'
                        : _selectedDay!.isBefore(today)
                            ? 'Past Events'
                            : 'Upcoming Events')
                    : 'Upcoming Events',
                style: style.bold18,
              ),
            ],
          ),
          BlocProvider(
            create: (context) => _astroBloc,
            child: BlocBuilder<AstroBloc, AstroState>(
              builder: (context, state) {
                if (state is AstroCalendarLoadedState) {
                  final contentList = state.calendar.content;

                  DateTime currentDate = DateTime.now();
                  // print("Current Date: $currentDate"); // Debugging line

                  final upcomingEvents = contentList.where((event) {
                    DateTime eventDate = DateTime.parse(event.date)
                        .toLocal(); // Convert to local time
                    bool isUpcoming = eventDate.isAfter(currentDate) ||
                        eventDate.isAtSameMomentAs(currentDate);
                    // print(
                    //     "Event: ${event.eventName}, Event Date: $eventDate, isUpcoming: $isUpcoming");
                    return isUpcoming;
                  }).toList();

                  upcomingEvents.sort((a, b) {
                    DateTime dateA = DateTime.parse(a.date)
                        .toLocal(); // Convert to local time
                    DateTime dateB = DateTime.parse(b.date)
                        .toLocal(); // Convert to local time
                    return dateA.compareTo(dateB); // Compare dates
                  });

                  if (_selectedDay != null) {
                    // print("Selected Date: $_selectedDay");

                    DateTime selectedDayWithoutTime = DateTime(
                        _selectedDay!.year,
                        _selectedDay!.month,
                        _selectedDay!.day);
                    // print(
                    //     "Normalized Selected Date: $selectedDayWithoutTime");

                    final selectedDayEvents = contentList.where((event) {
                      DateTime eventDate = DateTime.parse(event.date)
                          .toLocal(); // Convert to local time
                      DateTime eventDateWithoutTime = DateTime(
                          eventDate.year,
                          eventDate.month,
                          eventDate.day); // Remove time portion
                      bool isSelectedDay = eventDateWithoutTime
                          .isAtSameMomentAs(selectedDayWithoutTime);
                      // print(
                      //     "Event: ${event.eventName}, Event Date: $eventDateWithoutTime, isSelectedDay: $isSelectedDay");
                      return isSelectedDay;
                    }).toList();

                    for (var event in selectedDayEvents) {
                      if (!upcomingEvents.any((e) => e.date == event.date)) {
                        upcomingEvents.add(event);
                      }
                    }
                  }

                  return SizedBox(
                    height: upcomingEvents.length * 110,
                    child: upcomingEvents.isNotEmpty
                        ? ListView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: upcomingEvents.length,
                            itemBuilder: (context, index) {
                              final event = upcomingEvents[index];
                              DateTime date = DateTime.parse(event.date)
                                  .toLocal(); // Convert to local time

                              return SizedBox(
                                width: double.infinity,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 80,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.white,
                                      ),
                                      alignment: Alignment.center,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            DateFormat('d').format(date),
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 20,
                                            ),
                                          ),
                                          SizedBox(height: 10),
                                          Text(
                                            DateFormat('MMM').format(date),
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 20,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    // Event details section
                                    Expanded(
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 8.0),
                                        child: Container(
                                          height: 100,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                            color: Colors.white,
                                          ),
                                          padding: const EdgeInsets.all(10),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              // Event Name
                                              Text(
                                                event.eventName ??
                                                    "No event name",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                ),
                                              ),
                                              SizedBox(
                                                  height: 10), // Add spacing

                                              // Event Description
                                              Text(
                                                event.description ??
                                                    "No description available",
                                                style: TextStyle(fontSize: 12),
                                                maxLines: 2,
                                                overflow: TextOverflow
                                                    .ellipsis, // Limit text overflow
                                              ),
                                              SizedBox(height: 10),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
                        : Text(
                            "No events for this date",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                  );
                } else {
                  return const Center(child: SizedBox());
                }
              },
            ),
          )

          // BlocProvider(
          //   create: (context) => _astroBloc,
          //   child: BlocBuilder<AstroBloc, AstroState>(
          //     builder: (context, state) {
          //       if (state is AstroCalendarLoadedState) {
          //         final contentList = state.calendar.content;
          //
          //         DateTime currentDate = DateTime.now();
          //         // print("Current Date: $currentDate"); // Debugging line
          //
          //         final upcomingEvents = contentList.where((event) {
          //           DateTime eventDate = DateTime.parse(event.date)
          //               .toLocal(); // Convert to local time
          //           bool isUpcoming = eventDate.isAfter(currentDate) ||
          //               eventDate.isAtSameMomentAs(currentDate);
          //           // print(
          //           //     "Event: ${event.eventName}, Event Date: $eventDate, isUpcoming: $isUpcoming");
          //           return isUpcoming;
          //         }).toList();
          //
          //         if (_selectedDay != null) {
          //           // print("Selected Date: $_selectedDay");
          //
          //           DateTime selectedDayWithoutTime = DateTime(
          //               _selectedDay!.year,
          //               _selectedDay!.month,
          //               _selectedDay!.day);
          //           // print(
          //           //     "Normalized Selected Date: $selectedDayWithoutTime");
          //
          //           final selectedDayEvents = contentList.where((event) {
          //             DateTime eventDate = DateTime.parse(event.date)
          //                 .toLocal(); // Convert to local time
          //             DateTime eventDateWithoutTime = DateTime(
          //                 eventDate.year,
          //                 eventDate.month,
          //                 eventDate.day); // Remove time portion
          //             bool isSelectedDay = eventDateWithoutTime
          //                 .isAtSameMomentAs(selectedDayWithoutTime);
          //             // print(
          //             //     "Event: ${event.eventName}, Event Date: $eventDateWithoutTime, isSelectedDay: $isSelectedDay");
          //             return isSelectedDay;
          //           }).toList();
          //
          //           for (var event in selectedDayEvents) {
          //             if (!upcomingEvents.any((e) => e.date == event.date)) {
          //               upcomingEvents.add(event);
          //             }
          //           }
          //         }
          //
          //
          //
          //         return SizedBox(
          //           height: 500.0, // Set a fixed height for the content
          //           child: upcomingEvents.isNotEmpty
          //               ? ListView.builder(
          //                   itemCount: upcomingEvents.length,
          //                   itemBuilder: (context, index) {
          //                     final event = upcomingEvents[index];
          //                     DateTime date = DateTime.parse(event.date)
          //                         .toLocal(); // Convert to local time
          //
          //                     return SizedBox(
          //                       width: double.infinity,
          //                       child: Row(
          //                         crossAxisAlignment: CrossAxisAlignment.start,
          //                         children: [
          //                           Container(
          //                             width: 50,
          //                             height: 80,
          //                             decoration: BoxDecoration(
          //                               borderRadius: BorderRadius.circular(10),
          //                               color: Colors.white,
          //                             ),
          //                             alignment: Alignment.center,
          //                             child: Column(
          //                               mainAxisAlignment:
          //                                   MainAxisAlignment.center,
          //                               crossAxisAlignment:
          //                                   CrossAxisAlignment.center,
          //                               children: [
          //                                 Text(
          //                                   DateFormat('d').format(date),
          //                                   style: TextStyle(
          //                                     fontWeight: FontWeight.bold,
          //                                     fontSize: 20,
          //                                   ),
          //                                 ),
          //                                 SizedBox(height: 10),
          //                                 Text(
          //                                   DateFormat('MMM').format(date),
          //                                   style: TextStyle(
          //                                     fontWeight: FontWeight.bold,
          //                                     fontSize: 20,
          //                                   ),
          //                                 ),
          //                               ],
          //                             ),
          //                           ),
          //                           SizedBox(width: 5),
          //                           // Event details section
          //                           Expanded(
          //                             child: Padding(
          //                               padding: const EdgeInsets.only(bottom: 8.0),
          //                               child: Container(
          //                                 height: 100,
          //                                 decoration: BoxDecoration(
          //                                   borderRadius:
          //                                       BorderRadius.circular(14),
          //                                   color: Colors.white,
          //                                 ),
          //                                 padding: const EdgeInsets.all(10),
          //                                 child: Column(
          //                                   crossAxisAlignment:
          //                                       CrossAxisAlignment.start,
          //                                   children: [
          //                                     // Event Name
          //                                     Text(
          //                                       event.eventName ??
          //                                           "No event name",
          //                                       style: TextStyle(
          //                                         fontWeight: FontWeight.bold,
          //                                         fontSize: 16,
          //                                       ),
          //                                     ),
          //                                     SizedBox(height: 10), // Add spacing
          //
          //                                     // Event Description
          //                                     Text(
          //                                       event.description ??
          //                                           "No description available",
          //                                       style: TextStyle(fontSize: 12),
          //                                       maxLines: 2,
          //                                       overflow: TextOverflow
          //                                           .ellipsis, // Limit text overflow
          //                                     ),
          //                                     SizedBox(height: 10),
          //                                   ],
          //                                 ),
          //                               ),
          //                             ),
          //                           ),
          //                         ],
          //                       ),
          //                     );
          //                   },
          //                 )
          //               : Text(
          //             "No events for this date",
          //             style: TextStyle(
          //               fontSize: 16,
          //               fontWeight: FontWeight.bold,
          //               color: Colors.grey,
          //             ),
          //           ),
          //         );
          //       } else {
          //         return const Center(child: SizedBox());
          //       }
          //     },
          //   ),
          // )
        ],
      ),
    );
  }
}
