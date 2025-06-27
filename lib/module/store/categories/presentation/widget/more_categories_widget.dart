import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class MoreCategoryPage extends StatefulWidget {
  final String imagePath;
  final String text;
  final bool isSelected;

  const MoreCategoryPage({
    super.key,
    required this.imagePath,
    required this.text,
    required this.isSelected,
  });

  @override
  MoreCategoryPageState createState() => MoreCategoryPageState();
}

class MoreCategoryPageState extends State<MoreCategoryPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 53,
      decoration: BoxDecoration(
        color: widget.isSelected
            ? const Color(0xFFCD9738)
            : Colors.transparent, // Update background color
        border: Border.all(
          color: widget.isSelected
              ? const Color(0xFFCD9738)
              : const Color(0xFFCFCFCF).withOpacity(0.4),
          width: 0.5, // Border width
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          5.wGap,
          Image.network(
            widget.imagePath,
            width: 32,
            height: 32,
            errorBuilder: (context, _, __) {
              return const SizedBox(
                width: 32,
                height: 32,
              );
            },
            loadingBuilder: (context, child, __) {
              return SizedBox(
                width: 32,
                height: 32,
                child: child,
              );
            },
          ),
          10.wGap,
          Expanded(
            child: Text(
              widget.text,
              style: TextStyle(
                fontSize: 11,
                color: widget.isSelected
                    ? Colors.white
                    : Colors.black, // Update text color
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
