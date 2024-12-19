import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../utils/common_widgets/common_border_widget.dart';

class CalendarTimePickerWidget extends StatefulWidget {
  const CalendarTimePickerWidget({Key? key}) : super(key: key);

  @override
  _CalendarTimePickerWidgetState createState() =>
      _CalendarTimePickerWidgetState();
}

class _CalendarTimePickerWidgetState extends State<CalendarTimePickerWidget> {
  TextEditingController _dateController = TextEditingController();
  TextEditingController _timeController = TextEditingController();

  DateTime? _selectedDate;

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
                    const Text(
                      "Choose Date",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Manrope',
                      ),
                    ),
                    IconButton(
                      icon: SvgPicture.asset(
                        SvgIcons.cross,
                        height: 20,
                        width: 20,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    )
                  ],
                ),
                const SizedBox(height: 10.0),
                CalendarDatePicker(
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1900),
                  lastDate: DateTime(2100),
                  onDateChanged: (date) {
                    setState(() {
                      _selectedDate = date;
                      _dateController.text =
                      "${date.day.toString().padLeft(2, '0')} "
                          "${date.month.toString().padLeft(2, '0')} "
                          "${date.year}";
                    });
                  },
                ),
                const SizedBox(height: 20.0),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Choose Time Slot",
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Manrope',
                    ),
                  ),
                ),
                const SizedBox(height: 8.0),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                child: CustomPaint(
                  painter: GradientBorderPainter(),
                  child: TextField(
                    controller: _timeController,
                    style: const TextStyle(
                      color: Color(0xFFB0B0B0),
                    ),
                    decoration: const InputDecoration(
                      hintText: "00:00 am/pm",
                      hintStyle: TextStyle(
                        color: Color(0xFFB0B0B0),
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
                const SizedBox(height: 20.0),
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
          const Text(
            'Select Puja Date/Time',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 18,
            // fontFamily: 'Cabinet Grotesk'
            ),
          ),
          const SizedBox(height: 8.0),
          GestureDetector(
            onTap: () => _openCustomCalendar(context),
            child: CustomPaint(
              painter: GradientBorderPainter(),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _dateController.text.isNotEmpty
                          ? _dateController.text
                          : "DD/MM/YYYY",
                      style: const TextStyle(
                        fontSize: 16.0,
                        color: Color(0xFFB0B0B0),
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
          ),
        ],
      ),
    );
  }
}