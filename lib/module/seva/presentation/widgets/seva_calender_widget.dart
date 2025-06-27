import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/seva/data/details_args_screen.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import 'expansion_widget.dart';
class SevaCalenderWidget extends StatefulWidget {
  const SevaCalenderWidget({super.key,required this.args});
  final DetailsScreenArgs args;
  @override
  State<SevaCalenderWidget> createState() => _SevaCalenderWidgetState();
}

class _SevaCalenderWidgetState extends State<SevaCalenderWidget> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  String selectedSlot = '4pm - 6pm'; // Default slot
  List<String> slots = ['8am - 10am', '10am - 12pm', '4pm - 6pm', '6pm - 8pm'];
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return SafeArea(
      child: Container(
        height: 628.h,
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Select Seva Date & Time',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      CustomSvgIcons(
                        icon:SvgIcons.cancelIcon,
                        width: 20.w,
                        height: 20.h,
                        onTap:()=>context.pop(),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 18.0,right: 18.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Available Time Slots',
                        style:style.bold16!.copyWith(
                          color: Colors.black,
                          fontFamily: "CabinetGrotesk",
                          fontWeight:FontWeight.w500,
                        ),
                      ),
                      8.hGap,
                      Container(
                        width: 343.w,
                        height: 52.h,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(width:1,color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            CustomSvgIcons(
                              icon: SvgIcons.clockIcon,
                              width: 20.w,
                              height: 20.h,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: selectedSlot,
                                  isExpanded: true,
                                  icon: CustomSvgIcons(
                                    icon: SvgIcons.dropdownexpand,
                                    width: 20.w,
                                    height: 10.h,
                                  ),
                                  items: slots.map((slot) {
                                    return DropdownMenuItem<String>(
                                      value: slot,
                                      child: Text(
                                        slot,
                                        style: style.bold16!.copyWith(
                                          color: Colors.black,
                                          fontFamily: "CabinetGrotesk",
                                          fontWeight:FontWeight.w700,
                                          fontSize: 18,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (value) {
                                    if (value != null) {
                                      setState(() {
                                        selectedSlot = value;
                                      });
                                    }
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            24.hGap,
            Padding(
              padding: const EdgeInsets.only(right: 18.0,left: 18.0),
              child: Container(
                width: double.maxFinite,
                  height:367.h,
                  padding: const EdgeInsets.only(
                      left: 10, right: 10, top: 10, bottom: 15),
                  // margin:EdgeInsets.only(bottom:200.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white,
                    border: Border.all(width: 1,color: Colors.grey),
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
                    print(_selectedDay);
                      String formattedDate =
                      DateFormat('yyyy-MM-dd').format(selectedDay);
                    },
                    calendarStyle: CalendarStyle(
                      defaultTextStyle: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                      weekendTextStyle: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                      todayTextStyle: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                      todayDecoration: const BoxDecoration(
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
                        // bool isMarked = markedDays.any((markedDay) => DateTime(
                        //     markedDay.year, markedDay.month, markedDay.day)
                        //     .isAtSameMomentAs(normalizedDay));


                        // return Positioned(
                        //   bottom: 5,
                        //   child: Container(
                        //     width: 6,
                        //     height: 6,
                        //     decoration: const BoxDecoration(
                        //       color: Colors.red,
                        //       shape: BoxShape.circle,
                        //     ),
                        //   ),
                        // );
                      },
                    ),
                  ),
              ),
            ),
            24.hGap,
            SizedBox(
                width: 343.w,
                height: 56.h,
                child: CommonElevatedButton(
                  label:'Done',
                  onPressed: () {
                    context.push(Routes.newDetailsScreen,
                        extra: DetailsScreenArgs(
                            itemType: 'Seva',
                            itemId: '101',
                            totalAmount:widget.args.totalAmount,
                            selectedDay: 'monday',
                            selectedSlot: selectedSlot,
                            sevas: widget.args.sevas,
                            addresses: [],
                            temple:widget.args.temple,
                            selectedDate:_selectedDay,
                        )
                    );
                  },
                )
            ),
          ],
        ),
      ),
    );
  }
}


