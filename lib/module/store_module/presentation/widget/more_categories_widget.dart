import 'package:flutter/material.dart';

class MoreCategoryPage extends StatefulWidget {
  final String imagepath;
  final String text;
  final Function(String) onCategorySelected;
  final bool isSelected; // Receive the `isSelected` value

  MoreCategoryPage({
    required this.imagepath,
    required this.text,
    required this.onCategorySelected,
    required this.isSelected, // Receive `isSelected` value
  });

  @override
  _MoreCategoryPageState createState() => _MoreCategoryPageState();
}

class _MoreCategoryPageState extends State<MoreCategoryPage> {
  bool _isSelected = false;

  @override
  void initState() {
    super.initState();
    // Initialize local state with the parent passed `isSelected`
    _isSelected = widget.isSelected;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            // Call the parent function and pass the category name
            widget.onCategorySelected(widget.text);

            // Toggle the selection state locally
            setState(() {
              _isSelected = !_isSelected;
            });
          },
          child: Container(
            width: 105,
            height: 53,
            decoration: BoxDecoration(
              color: _isSelected ? Color(0xFFCD9738) : Colors.transparent, // Update background color
              border: Border.all(
                color: Color(0xFFCFCFCF),
                width: 1,  // Border width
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
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.text,
                    style: TextStyle(
                      fontSize: 11,
                      color: _isSelected ? Colors.white : Colors.black, // Update text color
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
