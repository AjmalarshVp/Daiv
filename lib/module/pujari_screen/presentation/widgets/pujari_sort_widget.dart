import 'package:flutter/material.dart';

class PujariSortWidget extends StatefulWidget {
  final int selectedIndex;

  const PujariSortWidget({super.key, this.selectedIndex = -1});

  @override
  PujariSortWidgetState createState() => PujariSortWidgetState();
}

class PujariSortWidgetState extends State<PujariSortWidget> {
  final List<String> sortingValue = [
    "Recommended",
    "New Arrivals",
    "Popularity",
    "Customer Rating",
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
        },
      ),
    );
  }
}
