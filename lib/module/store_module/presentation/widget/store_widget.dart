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
        width: 84,
        height: 74,
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
          border: isSelected
              ? Border.all(color: Color(0xFFAE6F29), width: 2)
              : null,
        ),
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              height: 29.73,
              width: 32,
            ),
            SizedBox(height: 4),
            Text(
              categoryText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
              // overflow: TextOverflow.fade, // Ensures that the text doesn't overflow
              maxLines: 1,
              softWrap: false,
            ),
          ],
        ),
      )
    );
  }
}
