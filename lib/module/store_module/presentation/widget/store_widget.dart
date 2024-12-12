import 'package:flutter/material.dart';

class StoreLandingWidget extends StatelessWidget {
  final String imagePath;
  final String categoryText;
  final bool isSelected;
  final Function(String) onCategorySelected;

  StoreLandingWidget({
    required this.imagePath,
    required this.categoryText,
    required this.onCategorySelected,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onCategorySelected(categoryText);
      },
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
          border: isSelected
              ? Border.all(color: Color(0xFFAE6F29), width: 2)
              : null,
        ),
        padding: EdgeInsets.symmetric(horizontal: 26),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              imagePath,
              height: 20,
              width: 20,
            ),
            SizedBox(width: 8),
            Text(
              categoryText,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
