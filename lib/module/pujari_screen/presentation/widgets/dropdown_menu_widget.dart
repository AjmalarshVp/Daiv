import 'package:flutter/material.dart';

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
      onTap: () {
        onSelect(text); // Call the onSelect callback to update the selected value
        Navigator.pop(context); // Close the popup
      },      child: Row(
        children: [
          Container(
            height: 20,
            width: 20,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xffcd9738)),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isSelected ? Icons.circle : null,
              color: const Color(0xffcd9738),
              size: 15,
            ),
          ),
          SizedBox(width: 10),
          Text(text),
        ],
      ),
    );
  }
}
