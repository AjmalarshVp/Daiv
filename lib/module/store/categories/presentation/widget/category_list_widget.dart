import 'package:flutter/material.dart';

class CategoriesList extends StatefulWidget {
  final String selectedCategory;
  final String imagePath;

  const CategoriesList({
    super.key,
    required this.selectedCategory,
    required this.imagePath,
  });

  @override
  CategoriesListState createState() => CategoriesListState();
}

class CategoriesListState extends State<CategoriesList> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Container(
          height: 120,
          width: 130,
          decoration: const BoxDecoration(
            color: Color(0xFFE6E6E6),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.network(
                widget.imagePath,
                height: 32,
                width: 32,
                fit: BoxFit.contain,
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
              const SizedBox(height: 8),
              Flexible(
                child: Text(
                  widget.selectedCategory,
                  style: const TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w400,
                  ),
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
