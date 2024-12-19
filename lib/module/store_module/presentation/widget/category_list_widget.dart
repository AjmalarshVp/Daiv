import 'package:flutter/material.dart';

class CategoriesList extends StatefulWidget {
  final String selectedCategory;
  final String imagepath;

  CategoriesList({
    required this.selectedCategory,
    required this.imagepath,
  });

  @override
  _CategoriesListState createState() => _CategoriesListState();
}

class _CategoriesListState extends State<CategoriesList> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 120,
        width: 130,
        decoration: BoxDecoration(
          color: Color(0xFFE6E6E6), // Background color
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              widget.imagepath,
              height: 60,
              width: 60,
              fit: BoxFit.contain,
            ),

            Flexible(
              child: Text(
                widget.selectedCategory,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                maxLines: 2,
              ),
            ),
          ],
        ),
      ),

    );
  }
}
