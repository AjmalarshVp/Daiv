import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class ActionButtonWidget extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color? borderColor;
  final Color? textColor;

  const ActionButtonWidget({
    super.key,
    required this.label,
    required this.onPressed,
    this.borderColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: borderColor ?? const Color(0xFF8C5E26),
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              fontFamily: "Manrope",
              color: textColor ?? const Color(0xFF020101),
            ),
          ),
        ),
      ),
    );
  }
}
