import 'package:flutter/material.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';

class CustomDropdownField extends StatelessWidget {
  final String label;
  final bool isRequired;
  final List<String> items;
  final String? value;
  final ValueChanged<String?>? onChanged;
  final String? dropdownArrowIcon;

  CustomDropdownField({
    required this.label,
    this.isRequired = false,
    required this.items,
    this.value,
    this.onChanged,
    this.dropdownArrowIcon,
  });

  @override
  Widget build(BuildContext context) {


    String iconToUse = dropdownArrowIcon ?? SvgIcons.downwardArrow;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            children: [
              if (isRequired)
                TextSpan(
                  text: '*',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
        SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          items: items
              .map((item) => DropdownMenuItem<String>(
            value: item,
            child: Text(item),
          ))
              .toList(),
          onChanged: onChanged,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding: EdgeInsets.symmetric(
              vertical: 6.0,
              horizontal: 12.0,
            ),
          ),
          icon: CustomSvgIcons(
            icon: SvgIcons.downwardArrow,
            width: 10,
            height: 10,
          ),
        ),
        SizedBox(height: 10),
      ],
    );
  }
}
