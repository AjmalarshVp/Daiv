import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/args/add_seva_details_args.dart';
import 'package:daiv/module/seva/presentation/args/time_slot_args.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../data/models/time_slot_model.dart';

//
// class SevaCalenderWidget extends StatefulWidget {
//   const SevaCalenderWidget({super.key, required this.args});
//
//   final TimeSlotArgs args;
//
//   @override
//   State<SevaCalenderWidget> createState() => _SevaCalenderWidgetState();
// }
//
// class _SevaCalenderWidgetState extends State<SevaCalenderWidget> {
//   DateTime _focusedDay = DateTime.now();
//   DateTime? _selectedDay;
//   late SevaBloc _sevaBloc;
//
//   String selectedSlot = '4pm - 6pm'; // Default slot
//   List<String> slots = ['8am - 10am', '10am - 12pm', '4pm - 6pm', '6pm - 8pm'];
//
//   @override
//   void initState() {
//     _sevaBloc = SevaBloc(SevaRepositoryImpl())
//       ..add(
//         FetchTimeSlotEvent(
//           templeId: widget.args.sevaId.toInt() ?? 0,
//         ),
//       );
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     return BlocProvider.value(
//       value: _sevaBloc,
//       child: BlocListener<SevaBloc, SevaState>(
//         listener: (context, state) {
//           if (state is TimeSlotState) {
//             print("timeSlotModel.....${state.timeSlotModel}");
//             print("timeSlotModel.....${state.timeSlotModel.availableSlot}");
//             print(
//                 "timeSlotModel.....${state.timeSlotModel.availableSlot![0].day}");
//             print(
//                 "timeSlotModel.....${state.timeSlotModel.availableSlot![0].timings}");
//           }
//         },
//         child: SafeArea(
//           child: Column(
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.all(24.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         const Text(
//                           'Select Seva Date & Time',
//                           style: TextStyle(
//                             fontSize: 15,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.black,
//                           ),
//                         ),
//                         CustomSvgIcons(
//                           icon: SvgIcons.cancelIcon,
//                           width: 20.w,
//                           height: 20.h,
//                           onTap: () => context.pop(),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 18.0, right: 18.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Available Time Slots',
//                           style: style.bold16!.copyWith(
//                             color: Colors.black,
//                             fontFamily: "CabinetGrotesk",
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                         8.hGap,
//                         Container(
//                           width: 343.w,
//                           height: 62.h,
//                           padding: const EdgeInsets.all(12),
//                           decoration: BoxDecoration(
//                             border: Border.all(
//                                 width: 1, color: Colors.grey.shade300),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Row(
//                             children: [
//                               CustomSvgIcons(
//                                 icon: SvgIcons.clockIcon,
//                                 width: 20.w,
//                                 height: 20.h,
//                               ),
//                               const SizedBox(width: 8),
//                               Expanded(
//                                 child: DropdownButtonHideUnderline(
//                                   child: DropdownButton<String>(
//                                     value: selectedSlot,
//                                     isExpanded: true,
//                                     icon: CustomSvgIcons(
//                                       icon: SvgIcons.dropdownexpand,
//                                       width: 20.w,
//                                       height: 10.h,
//                                     ),
//                                     items: slots.map((slot) {
//                                       return DropdownMenuItem<String>(
//                                         value: slot,
//                                         child: Text(
//                                           slot,
//                                           style: style.bold16!.copyWith(
//                                             color: Colors.black,
//                                             fontFamily: "CabinetGrotesk",
//                                             fontWeight: FontWeight.w700,
//                                             fontSize: 18,
//                                           ),
//                                         ),
//                                       );
//                                     }).toList(),
//                                     onChanged: (value) {
//                                       if (value != null) {
//                                         setState(() {
//                                           selectedSlot = value;
//                                         });
//                                       }
//                                     },
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               24.hGap,
//               Padding(
//                 padding: const EdgeInsets.only(right: 18.0, left: 18.0),
//                 child: Container(
//                   width: double.maxFinite,
//                   // height:.h,
//                   padding: const EdgeInsets.only(
//                       left: 10, right: 10, top: 10, bottom: 15),
//                   // margin:EdgeInsets.only(bottom:200.h),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(14),
//                     color: Colors.white,
//                     border: Border.all(width: 1, color: Colors.grey),
//                     boxShadow: [
//                       BoxShadow(
//                         color: const Color(0xFF000000).withOpacity(0.14),
//                         blurRadius: 3,
//                         spreadRadius: 1,
//                         offset: const Offset(0, 5),
//                       ),
//                     ],
//                   ),
//                   child: TableCalendar(
//                     firstDay: DateTime(2020),
//                     lastDay: DateTime(2030),
//                     focusedDay: _focusedDay,
//                     selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
//                     onDaySelected: (selectedDay, focusedDay) {
//                       setState(() {
//                         _selectedDay = selectedDay;
//                         _focusedDay = focusedDay;
//                       });
//                       print(_selectedDay);
//                       String formattedDate =
//                           DateFormat('yyyy-MM-dd').format(selectedDay);
//                     },
//                     calendarStyle: CalendarStyle(
//                       defaultTextStyle: const TextStyle(
//                         color: Colors.black,
//                         fontSize: 16,
//                       ),
//                       weekendTextStyle: const TextStyle(
//                         color: Colors.black,
//                         fontSize: 16,
//                       ),
//                       todayTextStyle: const TextStyle(
//                         color: Colors.black,
//                         fontSize: 16,
//                       ),
//                       todayDecoration: const BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.transparent,
//                         image: DecorationImage(
//                           fit: BoxFit.cover,
//                           image: AssetImage(AssetsPath.currentDate),
//                           // Image path
//                         ),
//                       ),
//                       selectedDecoration: BoxDecoration(
//                         color: Colors.brown.shade100,
//                         shape: BoxShape.circle,
//                       ),
//                       markersAlignment: Alignment.bottomCenter,
//                       markerDecoration: const BoxDecoration(
//                         color: Colors.red,
//                         shape: BoxShape.circle,
//                       ),
//                     ),
//                     daysOfWeekStyle: const DaysOfWeekStyle(
//                       weekendStyle: TextStyle(color: Colors.black),
//                       weekdayStyle: TextStyle(color: Colors.black),
//                     ),
//                     headerStyle: const HeaderStyle(
//                       formatButtonVisible: false,
//                       titleCentered: true,
//                       titleTextStyle: TextStyle(
//                         color: Colors.black,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 20,
//                       ),
//                       leftChevronIcon:
//                           Icon(Icons.chevron_left, color: Colors.black),
//                       rightChevronIcon:
//                           Icon(Icons.chevron_right, color: Colors.black),
//                     ),
//                     calendarBuilders: CalendarBuilders(
//                       markerBuilder: (context, day, events) {
//                         DateTime normalizedDay =
//                             DateTime(day.year, day.month, day.day);
//                         // bool isMarked = markedDays.any((markedDay) => DateTime(
//                         //     markedDay.year, markedDay.month, markedDay.day)
//                         //     .isAtSameMomentAs(normalizedDay));
//
//                         // return Positioned(
//                         //   bottom: 5,
//                         //   child: Container(
//                         //     width: 6,
//                         //     height: 6,
//                         //     decoration: const BoxDecoration(
//                         //       color: Colors.red,
//                         //       shape: BoxShape.circle,
//                         //     ),
//                         //   ),
//                         // );
//                       },
//                     ),
//                   ),
//                 ),
//               ),
//               24.hGap,
//               SizedBox(
//                   width: 343.w,
//                   height: 56.h,
//                   child: CommonElevatedButton(
//                     label: 'Done',
//                     onPressed: () {
// context.push(Routes.newDetailsScreen,
//     extra: DetailsScreenArgs(
//       itemType: 'Seva',
//       itemId: '101',
//       totalAmount: widget.args.totalAmount,
//       selectedDay: 'monday',
//       selectedSlot: selectedSlot,
//       sevas: widget.args.sevas,
//       addresses: [],
//       temple: widget.args.temple,
//       selectedDate: _selectedDay,
//     ));
//                     },
//                   )),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class SevaCalenderWidget extends StatefulWidget {
  const SevaCalenderWidget({super.key, required this.args});

  final TimeSlotArgs args;

  @override
  State<SevaCalenderWidget> createState() => _SevaCalenderWidgetState();
}

class _SevaCalenderWidgetState extends State<SevaCalenderWidget> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  late SevaBloc _sevaBloc;

  List<String> _allSlots = [];
  List<int> _enabledWeekdays = []; // 1 (Monday) to 7 (Sunday)
  Map<int, List<String>> _dayToSlotMap = {}; // weekday int -> slot list
  String? selectedSlot;

  @override
  void initState() {
    super.initState();
    _sevaBloc = SevaBloc(SevaRepositoryImpl())
      ..add(FetchTimeSlotEvent(templeId: widget.args.sevaId.toInt()));
  }

  // void updateSlotData(TimeSlotModel timeSlotModel) {
  //   _enabledWeekdays.clear();
  //   _dayToSlotMap.clear();
  //
  //   for (final slot in timeSlotModel.availableSlot ?? []) {
  //     final day = slot.day?.toUpperCase() ?? '';
  //     final weekday = {
  //       'MONDAY': DateTime.monday,
  //       'TUESDAY': DateTime.tuesday,
  //       'WEDNESDAY': DateTime.wednesday,
  //       'THURSDAY': DateTime.thursday,
  //       'FRIDAY': DateTime.friday,
  //       'SATURDAY': DateTime.saturday,
  //       'SUNDAY': DateTime.sunday,
  //     }[day];
  //
  //     if (weekday != null) {
  //       _enabledWeekdays.add(weekday);
  //       final formattedSlots = slot.timings
  //           .map<String>((t) =>
  //               '${t.startTime.substring(0, 5)} - ${t.endTime.substring(0, 5)}')
  //           .toList();
  //       _dayToSlotMap[weekday] = formattedSlots;
  //     }
  //   }
  //
  //   // Default day slot
  //   final currentWeekday = DateTime.now().weekday;
  //   if (_enabledWeekdays.contains(currentWeekday)) {
  //     _allSlots = _dayToSlotMap[currentWeekday] ?? [];
  //     selectedSlot = _allSlots.isNotEmpty ? _allSlots.first : null;
  //   }
  //
  //   setState(() {});
  // }

  void updateSlotData(TimeSlotModel timeSlotModel) {
    _enabledWeekdays.clear();
    _dayToSlotMap.clear();

    for (final slot in timeSlotModel.availableSlot ?? []) {
      final day = slot.day?.toUpperCase() ?? '';
      final weekday = {
        'MONDAY': DateTime.monday,
        'TUESDAY': DateTime.tuesday,
        'WEDNESDAY': DateTime.wednesday,
        'THURSDAY': DateTime.thursday,
        'FRIDAY': DateTime.friday,
        'SATURDAY': DateTime.saturday,
        'SUNDAY': DateTime.sunday,
      }[day];

      if (weekday != null) {
        _enabledWeekdays.add(weekday);

        final formattedSlots = slot.timings.map<String>((t) {
          // Parse the time strings (assumes format like "09:00:00")
          DateTime start =
              DateFormat("HH:mm").parse(t.startTime.substring(0, 5));
          DateTime end = DateFormat("HH:mm").parse(t.endTime.substring(0, 5));

          // Convert to 12-hour format with AM/PM
          String startFormatted =
              DateFormat("hh:mm a").format(start).toLowerCase();
          String endFormatted = DateFormat("hh:mm a").format(end).toLowerCase();

          return '$startFormatted - $endFormatted';
        }).toList();

        _dayToSlotMap[weekday] = formattedSlots;
      }
    }

    // Default day slot
    final currentWeekday = DateTime.now().weekday;
    if (_enabledWeekdays.contains(currentWeekday)) {
      _allSlots = _dayToSlotMap[currentWeekday] ?? [];
      selectedSlot = _allSlots.isNotEmpty ? _allSlots.first : null;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return BlocProvider.value(
      value: _sevaBloc,
      child: BlocListener<SevaBloc, SevaState>(
        listener: (context, state) {
          if (state is TimeSlotState) {
            updateSlotData(state.timeSlotModel);
          }
        },
        child: SafeArea(
          child: Column(
            children: [
              // TITLE & CLOSE
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Select Seva Date & Time',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.black),
                    ),
                    CustomSvgIcons(
                      icon: SvgIcons.cancelIcon,
                      width: 20.w,
                      height: 20.h,
                      onTap: () => context.pop(),
                    ),
                  ],
                ),
              ),

              // DROPDOWN
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Available Time Slots',
                          style: style.bold16!.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.w500)),
                      8.hGap,
                      Container(
                        width: 343.w,
                        height: 62.h,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border:
                              Border.all(width: 1, color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            CustomSvgIcons(
                                icon: SvgIcons.clockIcon,
                                width: 20.w,
                                height: 20.h),
                            const SizedBox(width: 8),
                            Expanded(
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: selectedSlot,
                                  isExpanded: true,
                                  hint: const Text("Select Date"),
                                  icon: CustomSvgIcons(
                                      icon: SvgIcons.dropdownexpand,
                                      width: 20.w,
                                      height: 10.h),
                                  items: _allSlots.map((slot) {
                                    return DropdownMenuItem(
                                        value: slot,
                                        child: Text(slot, style: style.bold16));
                                  }).toList(),
                                  onChanged: (value) =>
                                      setState(() => selectedSlot = value),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ]),
              ),

              20.hGap,

              // CALENDAR
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white,
                    border: Border.all(width: 1, color: Colors.grey),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.14),
                          blurRadius: 3,
                          spreadRadius: 1,
                          offset: const Offset(0, 5)),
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

                        final weekday = selectedDay.weekday;
                        _allSlots = _dayToSlotMap[weekday] ?? [];
                        selectedSlot =
                            _allSlots.isNotEmpty ? _allSlots.first : null;
                      });
                    },
                    enabledDayPredicate: (day) {
                      final isValidWeekday =
                          _enabledWeekdays.contains(day.weekday);
                      final isFutureOrToday = !day.isBefore(
                        DateTime(DateTime.now().year, DateTime.now().month,
                            DateTime.now().day),
                      );
                      return isValidWeekday && isFutureOrToday;
                    },
                    // enabledDayPredicate: (day) =>
                    //     _enabledWeekdays.contains(day.weekday),
                    calendarStyle: CalendarStyle(
                      defaultTextStyle:
                          const TextStyle(color: Colors.black, fontSize: 16),
                      weekendTextStyle:
                          const TextStyle(color: Colors.black, fontSize: 16),
                      todayTextStyle:
                          const TextStyle(color: Colors.black, fontSize: 16),
                      todayDecoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.transparent,
                        image: DecorationImage(
                            fit: BoxFit.cover,
                            image: AssetImage(AssetsPath.currentDate)),
                      ),
                      selectedDecoration: BoxDecoration(
                          color: Colors.brown.shade100, shape: BoxShape.circle),
                      markersAlignment: Alignment.bottomCenter,
                      markerDecoration: const BoxDecoration(
                          color: Colors.red, shape: BoxShape.circle),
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
                          fontSize: 20),
                      leftChevronIcon:
                          Icon(Icons.chevron_left, color: Colors.black),
                      rightChevronIcon:
                          Icon(Icons.chevron_right, color: Colors.black),
                    ),
                  ),
                ),
              ),

              20.hGap,

              // DONE BUTTON
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 18.0, vertical: 16.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 56.h,
                  child: CommonElevatedButton(
                    label: 'Done',
                    onPressed: () {
                      if (_selectedDay != null && selectedSlot != null) {
                        // Use _selectedDay & selectedSlot
                        print('Date: $_selectedDay, Slot: $selectedSlot');
                      }

                      context.push(Routes.newDetailsScreen,
                          extra: SevaAddDetailsArgs(
                            id: widget.args.sevaId,
                            seva: widget.args.seva,
                            date: _selectedDay.toString() ?? "",
                            timeSlot: selectedSlot ?? '',
                            sevaContent: widget.args.sevaContent,
                          ));
                    },
                  ),
                ),
              ),
              110.hGap,
            ],
          ),
        ),
      ),
    );
  }
}
