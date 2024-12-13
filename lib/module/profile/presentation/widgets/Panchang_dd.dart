import 'package:flutter/material.dart';

class PanchangDropdownWidget extends StatelessWidget {
  final List<String> items;  // List of items to display in the dropdown
  final String? selectedItem; // Selected item
  final Function(String?)? onChanged; // Callback when a new item is selected
  final String label;  // Label to display for the dropdown

  const PanchangDropdownWidget({
    super.key,
    required this.items,
    this.selectedItem,
    this.onChanged,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),  // Space between label and dropdown
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),  // Border color
            borderRadius: BorderRadius.circular(8), // Rounded corners
          ),
          child: DropdownButton<String>(
            value: selectedItem,
            onChanged: onChanged,
            isExpanded: true,
            hint: Text("$label"),
            items: items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(item),
              );
            }).toList(),
            underline: SizedBox(),  // Remove default underline
          ),
        ),
      ],
    );
  }
}
