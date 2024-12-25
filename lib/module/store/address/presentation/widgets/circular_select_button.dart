import 'package:flutter/material.dart';

class CircularSelectButton extends StatelessWidget {
  const CircularSelectButton({super.key, required this.isSelected});
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.zero,
      height: 20,
      // Make the button smaller
      width: 20,
      // Adjust width accordingly
      decoration: const BoxDecoration(
        color: Color(0xff181822),
        borderRadius: BorderRadius.all(
          Radius.circular(6), // Adjust the corner radius to match smaller size
        ),
      ),
      child: Container(
        margin: EdgeInsets.zero,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected
                ? Theme.of(context).primaryColor
                : const Color(0xff67687C),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(1.0), // Reduce padding as well
          child: Icon(
            Icons.circle,
            size: 10, // Adjust icon size to fit inside the smaller container
            color: isSelected
                ? Theme.of(context).primaryColor
                : Colors.transparent,
          ),
        ),
      ),
    );
  }
}
