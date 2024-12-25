import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class CategoryWidget extends StatelessWidget {
  final String imagePath;
  final String categoryText;
  final bool isSelected;

  const CategoryWidget({
    super.key,
    required this.imagePath,
    required this.categoryText,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90.w,
      height: 118.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: isSelected
            ? const LinearGradient(colors: [
                Color(0xffAE6F29),
                Color(0xffF2CF66),
                Color(0xffFFEAAE),
                Color(0xffCD9738)
              ])
            : null,
        color: const Color(0xffE6E6E6),
      ),
      child: Container(
        margin: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : const Color(0xffE6E6E6),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            8.5.hGap,
            Image.network(
              imagePath,
              width: 45,
              height: 45,
              fit: BoxFit.contain,
            ),
            5.hGap,
            SizedBox(
              width: 90.w,
              child: Text(
                categoryText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
                // overflow: TextOverflow.fade, // Ensures that the text doesn't overflow
                maxLines: 2,
              ),
            ),
            8.5.hGap,
          ],
        ),
      ),
    );
  }
}
