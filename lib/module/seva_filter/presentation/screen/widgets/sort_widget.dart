import 'package:daiv/common_import.dart';

class SortWidget extends StatelessWidget {
  SortWidget({super.key});

  final List<String> sortingValue = [
    "Popularity",
    "Ratings (Low to High)",
    "Ratings (High to Low)",
    "Price (Low to High)",
    "Price (High to Low)"
  ];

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
            child: const Icon(
              Icons.circle,
              color: Color(0xffcd9738),
              size: 15,
            )),
        title: Text(sortingValue[index]),
      ),
    );
  }
}
