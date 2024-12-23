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
            widget.text,  // Your label for the dropdown
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 18,
              color: Colors.black,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: SizedBox(
              width: 373,
              height: 52,
              child: DropdownButtonFormField<String>(
                borderRadius: BorderRadius.circular(12),
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFFB0B0B0)),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFFB0B0B0)),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
                value: _selectedItem ?? widget.dropdownItems.first,
                hint: Text(
                  widget.hintText,
                  style: const TextStyle(
                    color: Color(0xFFB0B0B0),
                  ),
                ),
                onChanged: (newValue) {
                  setState(() {
                    _selectedItem = newValue;
                    print("Selected item: $_selectedItem");
                  });

                  FocusScope.of(context).requestFocus(FocusNode());
                },
                selectedItemBuilder: (BuildContext context) {
                  return widget.dropdownItems.map((item) {
                    return Text(
                      _selectedItem ?? widget.hintText,  // Show selected item or hint text
                      style: TextStyle(
                        color: _selectedItem == null ? Color(0xFFB0B0B0) : Colors.black, // Dim color for hint text and black for selected text
                        fontSize: 14,
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  }).toList();
                },
                items: [
                  // Custom dropdown item that contains the headline
                  DropdownMenuItem<String>(
                    value: '',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.headline,  // Display the headline inside the dropdown
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                        Divider(), // Optional: a separator for visual clarity
                      ],
                    ),
                  ),
                  // Add the dropdown items from the list
                  ...widget.dropdownItems.map((item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: DropdownMenuItemContent(
                        text: item,
                        isSelected: _selectedItem == item,
                        onSelect: (String value) {
                          setState(() {
                            _selectedItem = value;
                            print("Selected item inside dropdown: $_selectedItem");
                          });
                          FocusScope.of(context).requestFocus(FocusNode());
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
        ],
      ),
    );
  }
}
