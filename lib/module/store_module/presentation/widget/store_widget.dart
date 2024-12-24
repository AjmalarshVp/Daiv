import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class StoreLandingWidget extends StatelessWidget {
  final String imagePath;
  final String categoryText;
  final bool isSelected;
  final void Function() onCategorySelected;

  const StoreLandingWidget({
    super.key,
    required this.imagePath,
    required this.categoryText,
    required this.onCategorySelected,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          onCategorySelected.call();
        },
        child: Container(
          width: 100.w,
          decoration: BoxDecoration(
            color: const Color(0xFFE6E6E6),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              8.5.hGap,
              Image.asset(
                imagePath,
                width: 45,
                height: 45,
                fit: BoxFit.contain,
              ),
              Text(
                categoryText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
                // overflow: TextOverflow.fade, // Ensures that the text doesn't overflow
                maxLines: 1,
                softWrap: false,
              ),
              8.5.hGap,
            ],
          ),
        ));
  }
}
