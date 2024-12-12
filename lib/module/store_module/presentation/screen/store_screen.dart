import 'package:daiv/module/store_module/presentation/widget/product_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/assets_path.dart';
import '../widget/store_widget.dart';

class StoreLandingScreen extends StatefulWidget {
  @override

  _StoreLandingScreenState createState() => _StoreLandingScreenState();
}

class _StoreLandingScreenState extends State<StoreLandingScreen> {
  String? selectedCategoryName;

  final List<Map<String, String>> categories = [
    {'image': AssetsPath.kit, 'text': 'Samagri'},
    {'image': AssetsPath.ganesha, 'text': 'Idols & Decor'},
    {'image': AssetsPath.idols, 'text': 'Accessories & Others'},
    {'image': AssetsPath.idols, 'text': 'Pujari'},
  ];

  final Map<String, List<Map<String, String>>> categoryProducts = {
    'Samagri': [
      {'image': 'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg', 'text': '4.9(1205) Ratings','productName': 'Ganesha Combo kit (small)','amount':'₹800',},
      {'image': 'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg', 'text': '4.9(1205) Ratings','productName': 'Kalasha kit','amount':'₹800',},
      {'image': 'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg', 'text': '4.9(1205) Ratings','productName': 'Rakhi kit','amount':'₹800',},
      {'image': 'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg', 'text': '4.9(1205) Ratings','productName': 'Ganesha Combo','amount':'₹800',},

    ],
    'Idols & Decor': [
      {'image': 'https://web.s-cdn.boostkit.dev/webaction-files/5ac4f587beef72050ad4e284_product_images/lord-krishna-idol-3-feet-1-62e397c16c74b184412bddea.jpeg', 'text': '4.9(1205) Ratings','productName': 'Ganesha Combo','amount':'₹800',},
      {'image': 'https://urbancart.in/cdn/shop/products/4_d9e87893-58d8-442a-8164-8fa31948e552.jpg?v=1665816384&width=1200', 'text': '4.9(1205) Ratings','productName': 'Ganesha Combo','amount':'₹800',},
      {'image': 'https://apkamart.com/cdn/shop/files/krishna_statue_apkamart_1_c92d70f8-892d-48e2-a972-a1eaf5f2bebd.jpg?v=1729582367&width=1500', 'text': '4.9(1205) Ratings','productName': 'Ganesha Combo','amount':'₹800',},
      {'image': 'https://apkamart.com/cdn/shop/files/A63-2-_1_-Copy.jpg?v=1687423155&width=1100', 'text': '4.9(1205) Ratings','productName': 'Ganesha Combo','amount':'₹900',},

    ],
    'Accessories & Others': [
      {'image': 'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg', 'text': '4.9(1205) Ratings','productName': 'Ganesha Combo','amount':'₹900',},
      {'image': 'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg', 'text': '4.9(1205) Ratings','productName': 'Ganesha Combo','amount':'₹100',},
    ],
    'Pujari': [
      {'image': 'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg', 'text': '4.9(1205) Ratings','productName': 'Ganesha Combo','amount':'₹700',},
      {'image': 'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg', 'text': '4.9(1205) Ratings','productName': 'Ganesha Combo','amount':'₹600',},
    ],
  };

  void onCategorySelected(String categoryName) {
    setState(() {
      selectedCategoryName = selectedCategoryName == categoryName ? null : categoryName;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: selectedCategoryName ?? 'Store',
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AssetsPath.bg),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Category selection
                  Wrap(
                    spacing: 10.0,
                    runSpacing: 10.0,
                    alignment: WrapAlignment.start,
                    children: List.generate(categories.length, (index) {
                      return StoreLandingWidget(
                        imagePath: categories[index]['image']!,
                        categoryText: categories[index]['text']!,
                        onCategorySelected: onCategorySelected,
                        isSelected: selectedCategoryName == categories[index]['text'],
                      );
                    }),
                  ),

                  if (selectedCategoryName != null) ...[
                    Wrap(
                      runSpacing: 20.0,
                      spacing: 10.0,
                      children: List.generate(
                          categoryProducts[selectedCategoryName!]?.length ?? 0, (index) {
                        return ProductListWidget(
                          categoryName: selectedCategoryName!,
                          imagePath: categoryProducts[selectedCategoryName!]![index]['image']!,
                          categoryText: categoryProducts[selectedCategoryName!]![index]['text']!,
                          productName: categoryProducts[selectedCategoryName!]![index]['productName']!,
                          amount: categoryProducts[selectedCategoryName!]![index]['amount']!,

                        );
                      }).toList(),
                    ),

                  ]
                  else ...[
                    SizedBox(height: 20),
                    Container(
                      height: 219,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12), // Curved edges
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3), // Shadow color
                            spreadRadius: 2,
                            blurRadius: 8,
                            offset: Offset(0, 3), // Shadow position
                          ),
                        ],
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.black,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                    ),
                                    child: Row(
                                      children: [
                                        SvgPicture.asset(
                                          SvgIcons.fire,
                                          height: 20,
                                          width: 20,
                                        ),
                                        SizedBox(width: 8),
                                        const Text(
                                          'New arrival',
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Ganesha combo kit',
                                style: TextStyle(
                                  fontSize: 24,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Celebrate Ganesh Chaturthi\n with All-in-One Devotion!',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: CommonElevatedButton(
                                  label: 'Shop Now',
                                  color: Colors.white,
                                  width: 93,
                                  height: 42,
                                ),
                              ),
                            ],
                          ),
                          Image.asset(
                            AssetsPath.lordganesha,
                            height: 130,
                            width: MediaQuery.of(context).size.width * 0.35,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      height: 230,
                      // width: MediaQuery.of(context).size.width * 0.9, // 90% of screen width
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12), // Curved edges
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3), // Shadow color
                            spreadRadius: 2,
                            blurRadius: 8,
                            offset: Offset(0, 3), // Shadow position
                          ),
                        ],
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.black,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                    ),
                                    child: Row(
                                      children: [
                                        SvgPicture.asset(
                                          SvgIcons.fire,
                                          height: 20,
                                          width: 20,
                                        ),
                                        SizedBox(width: 8),
                                        const Text(
                                          'Get upto 40% off',
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Puja Essentials',
                                style: TextStyle(
                                  fontSize: 24,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Grace your space with Divine \nEnergy',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: CommonElevatedButton(
                                  label: 'Shop Now',
                                  color: Colors.white,
                                  width: 93,
                                  height: 42,
                                ),
                              ),
                            ],
                          ),
                          Stack(
                            children: [
                              Image.asset(
                                AssetsPath.pujabsket,
                                height: 130,
                                // width: MediaQuery.of(context).size.width * 0.4, // 35% of screen width
                              ),
                              Positioned(
                                right: 60,
                                top: 50,
                                child: Image.asset(
                                  AssetsPath.coconut,
                                  height: 94,
                                  width: 83,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),),
      );
  }
}