import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../utils/common_widgets/common_border_widget.dart';
import '../../../utils/common_widgets/custom_svg_icons.dart'; // Ensure you have this dependency in pubspec.yaml

class CalendarFieldWidget extends StatefulWidget {
  const CalendarFieldWidget({Key? key}) : super(key: key);

  @override
  _CalendarFieldWidgetState createState() => _CalendarFieldWidgetState();
}

class _CalendarFieldWidgetState extends State<CalendarFieldWidget> {
  TextEditingController _dateController = TextEditingController(); // Controller for TextField

  Future<void> _selectDate(BuildContext context) async {
    DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900), // You can adjust the first date
      lastDate: DateTime(2100), // You can adjust the last date
    );

    if (selectedDate != null) {
      // Format the selected date and update the TextField controller
      setState(() {
        _dateController.text = "${selectedDate.day.toString().padLeft(2, '0')}/"
            "${selectedDate.month.toString().padLeft(2, '0')}/"
            "${selectedDate.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Text on the left side
          const Text(
            'Select Date',
            style: TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10.0),
          CustomPaint(
            painter: GradientBorderPainter(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => _selectDate(context), // Open calendar when TextField is tapped
                    child: AbsorbPointer( // Prevent keyboard from showing
                      child: TextField(
                        controller: _dateController, // Use the controller for the TextField
                        readOnly: true, // Make TextField read-only to prevent manual input
                        decoration: InputDecoration(
                          hintText: 'DD/MM/YYYY',  // Placeholder text
                          border: InputBorder.none,
                          // Add additional style if needed
                        ),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => _selectDate(context), // Open calendar when SVG icon is tapped
                  child: SvgPicture.asset(
                    SvgIcons.calender,
                    width: 24.0,
                    height: 24.0,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10.0),
        ],
      ),
    );
  }
}
