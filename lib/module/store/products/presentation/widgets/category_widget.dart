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
       width: 103.w,
       height: 75.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: const LinearGradient(
          colors: [
            Color(0xffAE6F29),
            Color(0xffF2CF66),
            Color(0xffFFEAAE),
            Color(0xffCD9738)
          ],
          begin: Alignment.topLeft,
        ),
        color: const Color(0xffE6E6E6),
      ),
      child: Padding(
        padding: const EdgeInsets.all(0.0),
        child: Container(
          margin: const EdgeInsets.all(2.0),
          decoration: BoxDecoration(
            color: !isSelected ? Colors.white : const Color(0xffFFE498),
            borderRadius: BorderRadius.circular(8),

            // gradient: isSelected
            //     ?  LinearGradient(
            //         colors: [
            //           // Color(0xffFFE498).withOpacity(0.8),
            //           // Color(0xffF4BC42).withOpacity(0.8),
            //           // Color(0xffCD9738).withOpacity(0.8),
            //           // Color(0xffFFEAAE),
            //           // Color(0xffCD9738)
            //         ],
            //         begin: Alignment.topCenter,
            //       )
            //     : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              9.hGap,
              Image.network(
                imagePath,
                width: 30.w,
                height: 30.w,
                fit: BoxFit.contain,
                errorBuilder: (context, _, __) {
                  return SizedBox(
                    width: 30.w,
                    height: 30.w,
                  );
                },
                loadingBuilder: (context, child, __) {
                  return SizedBox(
                    width: 30.w,
                    height: 30.w,
                    child: child,
                  );
                },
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
                    fontWeight: FontWeight.w600,
                  ),
                  // overflow: TextOverflow.fade, // Ensures that the text doesn't overflow
                  maxLines: 1,
                ),
              ),
              // 9.hGap,
            ],
          ),
        ),
      ),
    );
  }
}
