import 'package:flutter/material.dart';

import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../seva_filter/presentation/screen/widgets/filter_widget.dart';
import '../widget/product_list_widget.dart';
import 'arguments/category_list_args.dart';

class CategoryListScreen extends StatefulWidget {
  final CategoryListArgs args;

  const CategoryListScreen({Key? key, required this.args}) : super(key: key);

  @override
  _CategoryListWidgetState createState() => _CategoryListWidgetState();
}

class _CategoryListWidgetState extends State<CategoryListScreen> {
  String? selectedCategoryName = 'Samagri';  // Set a default value for selectedCategoryName

  final Map<String, List<Map<String, String>>> categoryProducts = {
    'Samagri': [
      {
        'image':
        'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg',
        'text': '4.9(1205) Ratings',
        'productName': 'Ganesha Combo kit (small)',
        'amount': '₹800',
        'offer': '80% OFF',
        'mrp': '160',
      },
      {
        'image':
        'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg',
        'text': '4.9(1205) Ratings',
        'productName': 'Kalasha kit',
        'amount': '₹800',
        'offer': '50% OFF',
        'mrp': '160',
      },
      {
        'image':
        'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg',
        'text': '4.9(1205) Ratings',
        'productName': 'Rakhi kit',
        'amount': '₹800',
        'offer': '50% OFF',
        'mrp': '160',
      },
      {
        'image':
        'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg',
        'text': '4.9(1205) Ratings',
        'productName': 'Shivaratri kit',
        'amount': '₹800',
        'offer': '50% OFF',
        'mrp': '160',
      },
    ],


    'Idols & Decor': [
      {
        'image':
        'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg',
        'text': '4.9(1205) Ratings',
        'productName': 'Regular Puja kit',
        'amount': '₹900',
        'offer': '50% OFF',
        'mrp': '160',
      },
      {
        'image':
        'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg',
        'text': '4.9(1205) Ratings',
        'productName': 'Agarabatti kit',
        'amount': '₹100',
        'offer': '50% OFF',
        'mrp': '160',
      },
    ],
    'More': [

      {
        'image':
        'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg',
        'text': '4.9(1205) Ratings',
        'productName': 'Ganesha Combo',
        'amount': '₹600',
        'offer': '50% OFF',
        'mrp': '160',
      },
    ],
  };

  String selectedCategory = '';

  @override
  Widget build(BuildContext context) {
    // Ensure the selected category is not null and provide a fallback
    final categoryName = selectedCategoryName ?? 'Samagri';

    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.args.categoryName
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Wrap(
            runSpacing: 20.0,
            spacing: 10.0,
            children: List.generate(
              categoryProducts[categoryName]?.length ?? 0,
                  (index) {
                return Padding(
                  padding: const EdgeInsets.only(left: 16.0), // Left side padding only
                  child: ProductListWidget(
                    categoryName: categoryName,
                    imagePath: categoryProducts[categoryName]![index]['image']!,
                    categoryText: categoryProducts[categoryName]![index]['text']!,
                    productName: categoryProducts[categoryName]![index]['productName']!,
                    amount: categoryProducts[categoryName]![index]['amount']!,
                    offer: categoryProducts[categoryName]![index]['offer']!,
                    price: categoryProducts[categoryName]![index]['mrp']!,
                  ),
                );
              },
            ),
          ),

        ),
      ),
      bottomNavigationBar: const FilterWidget(),

    );
  }
}
