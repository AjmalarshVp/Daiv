
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../utils/common_widgets/common_border_widget.dart';
import '../../../utils/common_widgets/custom_svg_icons.dart';
import 'dropdown_menu_widget.dart';

class TextfieldWidget extends StatefulWidget {
  final String text;
  final String hintText;
  final String headline;
  final List<String> dropdownItems;

  const TextfieldWidget({
    Key? key,
    required this.text,
    required this.dropdownItems,
    required this.hintText,
    required this.headline,
  }) : super(key: key);

  @override
  _TextfieldWidgetState createState() => _TextfieldWidgetState();
}

class _TextfieldWidgetState extends State<TextfieldWidget> {
  String? _selectedItem;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.text,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 18,
              // fontFamily: 'Cabinet Grotesk',
              color: Colors.black,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: CustomPaint(
              painter: GradientBorderPainter(),
              child: SizedBox(
                width: 373,
                height: 50,
                child: DropdownButtonFormField<String>(
                  borderRadius: BorderRadius.circular(12),
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                  value: _selectedItem,
                  hint: Text(
                    widget.hintText,
                    style: const TextStyle(
                      color: Color(0xFFB0B0B0),
                    ),
                  ),
                  onChanged: (newValue) {
                    setState(() {
                      _selectedItem = newValue;
                    });
                  },
                  selectedItemBuilder: (BuildContext context) {
                    return widget.dropdownItems.map((item) {
                      return Text(
                        item,
                        style: const TextStyle(color: Colors.black,
                          fontSize: 14,
                          fontFamily: 'Manrope',
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    }).toList();
                  },
                  items: [
                     DropdownMenuItem<String>(
                      value: null,
                      enabled: false,
                      child: Text(
                       widget.headline,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          fontFamily: 'Manrope',
                          fontSize: 16,
                        ),
                      ),
                    ),
                    ...widget.dropdownItems.map((item) {
                      return DropdownMenuItem<String>(
                        value: item,
                        child: DropdownMenuItemContent(
                          text: item,
                          isSelected: _selectedItem == item,
                          onSelect: (String value) {
                            setState(() {
                              _selectedItem = value;
                            });
                            Navigator.pop(context);
                          },
                        ),
                      );
                    }).toList(),
                  ],
                  dropdownColor: Colors.white,
                  icon: SvgPicture.asset(
                    SvgIcons.downwardArrow,
                    height: 6,
                    width: 10,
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