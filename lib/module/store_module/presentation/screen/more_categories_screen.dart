import 'package:flutter/material.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../widget/category_list_widget.dart';
import '../widget/more_categories_widget.dart';

class MainCategoriesScreen extends StatefulWidget {
  String selectedCategory = "";
  @override
  _MainCategoriesScreenState createState() => _MainCategoriesScreenState();
}

// Category to subcategories mapping
final Map<String, List<Map<String, dynamic>>> categorySubcategories = {
  'Samagri': [
    {'imagepath': AssetsPath.sticks, 'text': 'Pujari 1'},
    {'imagepath': AssetsPath.kit, 'text': 'Samagri 1'},
    {'imagepath': AssetsPath.diwalikit, 'text': 'Samagri 2'},
    {'imagepath': AssetsPath.sticks, 'text': 'Pujari 1'},

  ],
  'Pujari': [
    {'imagepath': AssetsPath.diwalikit, 'text': 'Samagri 2'},
    {'imagepath': AssetsPath.sticks, 'text': 'Pujari 1'},
    {'imagepath': AssetsPath.kit, 'text': 'Pujari 2'},
    {'imagepath': AssetsPath.sticks, 'text': 'Pujari 1'},

  ],
  'Idols & Decor': [
    {'imagepath': AssetsPath.ganesha, 'text': 'Idol 1'},
    {'imagepath': AssetsPath.idols, 'text': 'Idol 2'},
    {'imagepath': AssetsPath.sticks, 'text': 'Pujari 1'},

  ],
  'Accesories & Others': [
    {'imagepath': AssetsPath.idols, 'text': 'Accessory 1'},
    {'imagepath': AssetsPath.kit, 'text': 'Accessory 2'},
  ],
};

final List<Map<String, dynamic>> categories = [
  {'imagepath': AssetsPath.kit, 'text': 'Samagri'},
  {'imagepath': AssetsPath.idols, 'text': 'Pujari'},
  {'imagepath': AssetsPath.ganesha, 'text': 'Idols & Decor'},
  {'imagepath': AssetsPath.idols, 'text': 'Accesories & Others'},
];

class _MainCategoriesScreenState extends State<MainCategoriesScreen> {
  Map<String, bool> selectionState = {}; // Manage the selection state for each category
  String? selectedCategory;  // Track selected category
  String? selectedCategoryImage;

  // Function to handle category selection
  void onCategorySelected(String categoryName) {
    setState(() {
      if (selectedCategory == categoryName) {
        selectedCategory = null;
        selectedCategoryImage = null;
      } else {
        // If another category is selected, unselect the previous one and select the new one
        selectedCategory = categoryName;
        selectedCategoryImage = categoryName;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(title: 'Categories'),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Side: Categories List
          Expanded(
            child: Container(
              alignment: Alignment.topLeft,
              child: ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  String categoryText = categories[index]['text'];
                  return MoreCategoryPage(
                    imagepath: categories[index]['imagepath'],
                    text: categories[index]['text'],
                    isSelected: selectedCategory == categoryText, // Update selection
                    onCategorySelected: (String category) {
                      onCategorySelected(category); // Update the selection state
                    },
                  );
                },
              ),
            ),
          ),

          // Right Side: Display sub-categories if one is selected
          if (selectedCategory != null)
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.topLeft,
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1,
                  ),
                  // Get the subcategories for the selected category
                  itemCount: categorySubcategories[selectedCategory]!.length,
                  itemBuilder: (context, index) {
                    var item = categorySubcategories[selectedCategory]![index];
                    return Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: CategoriesList(
                        selectedCategory: item['text'],
                        imagepath: item['imagepath'] ?? '',
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
