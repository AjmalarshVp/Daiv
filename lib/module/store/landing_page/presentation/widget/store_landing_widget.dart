import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class StoreLandingWidget extends StatelessWidget {
  final String imagePath;
  final String categoryText;
  final void Function() onCategorySelected;

  const StoreLandingWidget({
    super.key,
    required this.imagePath,
    required this.categoryText,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onCategorySelected.call();
      },
      child: Container(
        width: 90.w,
        height: 80.h,
        decoration: BoxDecoration(
          color: const Color(0xFFE6E6E6),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            9.hGap,
            Image.asset(
              imagePath,
              width: 30.w,
              height: 30.w,
              fit: BoxFit.contain,
            ),
            5.hGap,
            SizedBox(
              width: 86.w,
              child: Text(
                categoryText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
                // overflow: TextOverflow.fade, // Ensures that the text doesn't overflow
                maxLines: 1,
              ),
            ),
            9.hGap,
          ],
        ),
      ),
    );
  }
}
