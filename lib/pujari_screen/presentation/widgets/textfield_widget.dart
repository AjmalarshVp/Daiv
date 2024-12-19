import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../utils/common_widgets/common_border_widget.dart';
import '../../../utils/common_widgets/custom_svg_icons.dart';

class TextfieldWidget extends StatefulWidget {
  final String text;
  final String hintText;
  final List<String> dropdownItems;
  const TextfieldWidget({Key? key, required this.text, required this.dropdownItems, required this.hintText}) : super(key: key);

  @override
  _TextfieldWidgetState createState() => _TextfieldWidgetState();
}

class _TextfieldWidgetState extends State<TextfieldWidget> {
  String? _selectedItem; // To store selected value

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start, // Align the text and dropdown
        children: [
          Text(
            widget.text,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0), // Adjust padding to match with Text
            child: CustomPaint(
              painter: GradientBorderPainter(),
              child: SizedBox(
                width: 343,
                height: 50,
                child: DropdownButtonFormField<String>(
                  borderRadius: BorderRadius.circular(12),
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                    enabledBorder: InputBorder.none, // Remove bottom border
                    focusedBorder: InputBorder.none, // Remove focused bottom border
                  ),
                  // value: _selectedItem,
                  // hint:  Text(widget.hintText),
                  onChanged: (newValue) {
                    setState(() {
                      _selectedItem = newValue;
                    });
                  },
                  items: widget.dropdownItems.map((item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child:
                      Row(
                        children: [
                          Radio<String>(
                            value: item,
                            groupValue: _selectedItem,

                            onChanged: (String? value) {
                              setState(() {
                                // _selectedItem = value;
                              });
                            },
                            activeColor: Color(0xFFCD9738), // Set radio button color
                          ),
                          Text(item,style: TextStyle(color: Colors.redAccent),),
                        ],
                      ),




                    );
                  }).toList(),
                  dropdownColor: Colors.white,
                  icon: SvgPicture.asset(
                    SvgIcons.downwardArrow,
                    height: 12,
                    width: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
