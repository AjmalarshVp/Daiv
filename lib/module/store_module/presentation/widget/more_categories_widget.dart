import 'package:flutter/material.dart';

class MoreCategoryPage extends StatefulWidget {
  final String imagepath;
  final String text;
  final Function(String) onCategorySelected;
  final bool isSelected;

  MoreCategoryPage({
    required this.imagepath,
    required this.text,
    required this.onCategorySelected,
    required this.isSelected,
  });

  @override
  _MoreCategoryPageState createState() => _MoreCategoryPageState();
}

class _MoreCategoryPageState extends State<MoreCategoryPage> {
  @override
  void didUpdateWidget(covariant MoreCategoryPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected != oldWidget.isSelected) {
      setState(() {
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            widget.onCategorySelected(widget.text);
          },
          child: Container(
            width: 105,
            height: 53,
            decoration: BoxDecoration(
              color: widget.isSelected
                  ? const Color(0xFFCD9738)
                  : Colors.transparent, // Update background color
              border: Border.all(
                color: const Color(0xFFCFCFCF),
                width: 1, // Border width
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(
                  widget.imagepath,
                  width: 32,
                  height: 32,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.text,
                    style: TextStyle(
                      fontSize: 11,
                      fontFamily: 'Manrope',
                      color: widget.isSelected ? Colors.white : Colors.black, // Update text color
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
