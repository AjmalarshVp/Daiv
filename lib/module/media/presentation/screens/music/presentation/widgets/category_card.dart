import 'package:daiv/module/media/presentation/screens/music/data/music_category.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class CategoryGrid extends StatefulWidget {
  final List<MusicCategory> categories;
  final Function(int,int) onCategorySelected;
  int? selectedId;

  CategoryGrid({
    super.key,
    required this.categories,
    required this.onCategorySelected,
    this.selectedId,
  });

  @override
  State<CategoryGrid> createState() => _CategoryGridState();
}

class _CategoryGridState extends State<CategoryGrid> {
  int? selectedCategoryIndex;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2.0),
      child: SizedBox(
        height: 90,
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8.0,
            crossAxisSpacing: 8.0,
            childAspectRatio: 167/70,
          ),
          itemCount: widget.categories.length,
          itemBuilder: (context, index) {
            final category = widget.categories[index];
            final isSelected = widget.selectedId == index;

            return GestureDetector(
              onTap: () {
                setState(() {
                  // if (selectedCategoryIndex == index) {
                  //   selectedCategoryIndex = null; // Deselect
                  // } else {
                    selectedCategoryIndex = index; // Select the category
                    widget.onCategorySelected(category.id ??
                        0, index); // Update parent with selected category name
                  // }
                // });
                });
              },
              child: CategoryCard(
                category: category,
                isSelected: isSelected,
              ),
            );
          },
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final MusicCategory category;
  final bool isSelected;

  const CategoryCard({
    Key? key,
    required this.category,
    required this.isSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(

      color: Colors.white,
      // padding:EdgeInsets.only(top: 19.h),
      child: Card(
        // color:Colors.blue,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isSelected ? const Color(0xFFAE6F29) : Colors.transparent,
            width: 2,
          ),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.network(
                category.image?.filePath ?? "",
                width: 35,
                height: 35,
                fit: BoxFit.cover,
                errorBuilder: (ctx, _, __) {
                  return const SizedBox(
                    width: 35,
                    height: 35,
                  );
                },
              ),
              const SizedBox(width: 12),
              Text(
                category.name ?? "",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
