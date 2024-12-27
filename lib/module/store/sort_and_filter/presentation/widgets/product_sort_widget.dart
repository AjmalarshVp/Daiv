import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProductSortWidget extends StatefulWidget {
  final int selectedIndex;

  const ProductSortWidget({super.key, this.selectedIndex = -1});

  @override
  ProductSortWidgetState createState() => ProductSortWidgetState();
}

enum SortByEnum { popularity, newest, highPrice, lowPrice, reviews }

class ProductSortWidgetState extends State<ProductSortWidget> {
  final List<String> sortingValue = [
    "Popularity",
    "Ratings (Low to High)",
    "Ratings (High to Low)",
    "Price (Low to High)",
    "Price (High to Low)"
  ];
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.selectedIndex;
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: sortingValue.length,
      itemBuilder: (context, index) => ListTile(
        leading: Container(
          height: 20,
          width: 20,
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xffcd9738)),
            shape: BoxShape.circle,
          ),
          child: Icon(
            selectedIndex == index ? Icons.circle : null,
            color: const Color(0xffcd9738),
            size: 15,
          ),
        ),
        title: Text(sortingValue[index]),
        onTap: () {
          setState(() {
            selectedIndex = index;
          });
          context.pop();
        },
      ),
    );
  }
}
