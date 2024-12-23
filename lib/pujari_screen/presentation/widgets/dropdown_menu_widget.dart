import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DropdownMenuItemContent extends StatelessWidget {
  final String text;
  final bool isSelected;
  final ValueChanged<String> onSelect;

  const DropdownMenuItemContent({
    Key? key,
    required this.text,
    required this.isSelected,
    required this.onSelect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onSelect(text),
      child: Row(
        children: [
          Radio<String>(
            value: text,
            groupValue: isSelected ? text : null,
            onChanged: (String? value) {
              if (value != null) {
                onSelect(value);
                Navigator.pop(context);
              }
            },
            activeColor: const Color(0xFFCD9738),
          ),
          Text(text),
        ],
      ),
    );
  }
}