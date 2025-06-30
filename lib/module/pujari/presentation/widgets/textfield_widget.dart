import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import 'dropdown_menu_widget.dart'; // Assuming this contains DropdownMenuItemContent

class TextFieldWidget extends StatefulWidget {
  final String text;
  final String hintText;
  final List<String> dropdownItems;
  final ValueNotifier<String> selectedValue;

  const TextFieldWidget({
    super.key,
    required this.text,
    required this.dropdownItems,
    required this.hintText,
    required this.selectedValue,
  });

  @override
  _TextFieldWidgetState createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  String? _selectedItem;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text, // Your label for the dropdown
          style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 18,
              color: Colors.black,
              fontFamily: "CabinetGrotesk"),
        ),
        10.hGap,
        Padding(
          padding: const EdgeInsets.only(top: 0.0),
          child: SizedBox(
            width: 379.w,
            height: 52,
            child: DropdownButtonFormField<String>(
              borderRadius: BorderRadius.circular(12),
              decoration: const InputDecoration(
                fillColor: Colors.white,
                filled: true,
                contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
              value: _selectedItem ?? widget.dropdownItems.first,
              hint: Text(
                widget.hintText,
                style: const TextStyle(
                  color: Color(0xFFB3B3B3),
                ),
              ),
              onChanged: (newValue) {
                setState(() {
                  _selectedItem = newValue;
                  print("Selected item: $_selectedItem");
                });

                FocusScope.of(context).requestFocus(FocusNode());
                context.pop();
              },
              selectedItemBuilder: (BuildContext context) {
                return widget.dropdownItems.map((item) {
                  return Text(
                    _selectedItem ??
                        widget.hintText, // Show selected item or hint text
                    style: TextStyle(
                      color: _selectedItem == null
                          ? const Color(0xFFB0B0B0)
                          : Colors.black,
                      // Dim color for hint text and black for selected text
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  );
                }).toList();
              },
              items: widget.dropdownItems.map((item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: DropdownMenuItemContent(
                    text: item,
                    isSelected: _selectedItem == item,
                    onSelect: (String value) {
                      setState(() {
                        _selectedItem = value;
                      });

                      widget.selectedValue.value = value;
                      FocusScope.of(context).requestFocus(FocusNode());
                      context.pop();
                    },
                  ),
                );
              }).toList(),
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
    );
  }
}
