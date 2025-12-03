import 'package:flutter/material.dart';

class CircularSelectButton extends StatelessWidget {
  const CircularSelectButton({super.key, required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.zero,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? const Color(0xffCD9738) : const Color(0xff67687C),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(1.0), // Reduce padding as well
        child: Icon(
          Icons.circle,
          size: 10, // Adjust icon size to fit inside the smaller container
          color: isSelected ? const Color(0xffCD9738) : Colors.transparent,
        ),
      ),
    );
  }
}
