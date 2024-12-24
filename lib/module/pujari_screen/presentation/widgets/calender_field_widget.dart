import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:table_calendar/table_calendar.dart';

extension DateTimeCompare on DateTime {
  bool isSameDay(DateTime other) {
    return this.year == other.year &&
        this.month == other.month &&
        this.day == other.day;
  }
}

class CalendarTimePickerWidget extends StatefulWidget {
  final String text;
  final String timeslot;
  final String date;

  const CalendarTimePickerWidget({
    Key? key,
    required this.text,
    required this.timeslot,
    required this.date,
  }) : super(key: key);

  @override
  _CalendarTimePickerWidgetState createState() =>
      _CalendarTimePickerWidgetState();
}

class _CalendarTimePickerWidgetState extends State<CalendarTimePickerWidget> {
  TextEditingController _dateController = TextEditingController();
  TextEditingController _timeController = TextEditingController();

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  Future<void> _openCustomCalendar(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.date,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Manrope',
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    )
                  ],
                ),
                const SizedBox(height: 10.0),
                TableCalendar(
                  firstDay: DateTime(1900),
                  lastDay: DateTime(2100),
                  focusedDay: DateTime.now(),
                  selectedDayPredicate: (day) {
                    return _selectedDate != null &&
                        day.isSameDay(_selectedDate!);
                  },
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDate = selectedDay;
                      _dateController.text =
                          "${selectedDay.day.toString().padLeft(2, '0')}/${selectedDay.month.toString().padLeft(2, '0')}/${selectedDay.year}";
                    });
                  },
                  calendarStyle: const CalendarStyle(
                    todayDecoration: BoxDecoration(
                      color: Colors.grey,
                      shape: BoxShape.rectangle,
                    ),
                    selectedDecoration: BoxDecoration(
                      color: Colors.grey,
                      shape: BoxShape.rectangle,
                    ),
                  ),
                ),
                const SizedBox(height: 20.0),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    widget.timeslot,
                    style: const TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Manrope',
                    ),
                  ),
                ),
                const SizedBox(height: 8.0),
                TextField(
                  controller: _timeController,
                  style: const TextStyle(
                    color: Colors.black,
                  ),
                  readOnly: true,
                  decoration: const InputDecoration(
                    hintText: "00:00 am/pm",
                    hintStyle: TextStyle(
                      color: Color(0xFFB0B0B0),
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.grey,
                        width: 1.0, // Border width
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.text,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 8.0),
          GestureDetector(
            onTap: () => _openCustomCalendar(context),
            child: Container(
              height: 52,
              width: 373,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFFB0B0B0),
                  width: 1.0,
                ),
              ),
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _dateController.text.isNotEmpty
                        ? _dateController.text
                        : "DD/MM/YYYY",
                    style: TextStyle(
                      fontSize: 16.0,
                      color: _dateController.text.isNotEmpty
                          ? Colors.black
                          : const Color(0xFFB0B0B0),
                    ),
                  ),
                  SvgPicture.asset(
                    SvgIcons.calendar2,
                    width: 24.0,
                    height: 24.0,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
