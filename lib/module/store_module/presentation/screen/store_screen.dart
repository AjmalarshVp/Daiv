import 'package:carousel_slider/carousel_slider.dart';
import 'package:daiv/module/store_module/presentation/widget/product_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/assets_path.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../../seva_filter/presentation/screen/widgets/filter_widget.dart';
import '../../../seva_filter/presentation/screen/widgets/sort_filter_widget.dart';
import '../../../store_filter/presentation/widgets/store_filter_widget.dart';
import '../../../store_filter/presentation/widgets/store_sort_filter_widget.dart';
import '../widget/new_arrival_widget.dart';
import '../widget/store_widget.dart';

class StoreLandingScreen extends StatefulWidget {
  @override
  _StoreLandingScreenState createState() => _StoreLandingScreenState();
}

class _StoreLandingScreenState extends State<StoreLandingScreen> {
  String? selectedCategoryName;
  CarouselSliderController carouselSliderController =
      CarouselSliderController();

  final List<Map<String, String>> categories = [
    {'image': AssetsPath.kit, 'text': 'Samagri'},
    {'image': AssetsPath.idols, 'text': 'Pujari'},
    {'image': AssetsPath.ganesha1, 'text': 'Idols & Decor'},
    {'image': AssetsPath.more, 'text': 'More'},
  ];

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
        'productName': 'Rakhi kit',
        'amount': '₹800',
        'offer': '50% OFF',
        'mrp': '160',
      },
    ],
    'Pujari': [
      {
        'image':
            'https://web.s-cdn.boostkit.dev/webaction-files/5ac4f587beef72050ad4e284_product_images/lord-krishna-idol-3-feet-1-62e397c16c74b184412bddea.jpeg',
        'text': '4.9(',
        'productName': 'Ganesha Idol',
        'amount': '₹800',
        'offer': '50% OFF',
        'mrp': '160',
      },
      {
        'image':
            'https://urbancart.in/cdn/shop/products/4_d9e87893-58d8-442a-8164-8fa31948e552.jpg?v=1665816384&width=1200',
        'text': '4.9',
        'productName': 'Shiva Idol',
        'amount': '₹800',
        'offer': '50% OFF',
        'mrp': '160',
      },
      {
        'image':
            'https://apkamart.com/cdn/shop/files/krishna_statue_apkamart_1_c92d70f8-892d-48e2-a972-a1eaf5f2bebd.jpg?v=1729582367&width=1500',
        'text': '4.9',
        'productName': 'Sai Baba Idol',
        'amount': '₹800',
        'offer': '50% OFF',
        'mrp': '160',
      },
      {
        'image':
            'https://apkamart.com/cdn/shop/files/A63-2-_1_-Copy.jpg?v=1687423155&width=1100',
        'text': '4.9(1205) Ratings',
        'productName': 'Hanuman Idol',
        'amount': '₹900',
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
  };

  final List<Map<String, String>> newarrivals = [
    {
      'discountText': 'New Arrival',
      'title': 'Ganesha combo kit',
      'subtitle': 'Grace your space with Divine',
      'buttonText': 'Shop Now',
      'imagePath': AssetsPath.lordganesha,
    },
    {
      'discountText': 'Get up to 40% off',
      'title': 'Puja Essentials',
      'subtitle': 'Grace your space with Divine \nEnergy',
      'buttonText': 'Shop Now',
      'imagePath': AssetsPath.pujabsket,
    },
  ];

  void onCategorySelected(String categoryName) {
    setState(() {
      if (categoryName == "More") {
        context.push(
          Routes.mainCategoriesScreen,
        );
      } else {
        selectedCategoryName =
            selectedCategoryName == categoryName ? null : categoryName;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: selectedCategoryName ?? 'Store',
        action: [
          IconButton(
            icon: SvgPicture.asset(
              SvgIcons.cart_icon,
              height: 20,
              width: 20,
            ),
            onPressed: () {
              context.push(
                Routes.myCartScreen,
              );
            },
          ),
          SizedBox(width: 10),
        ],
      ),
      body: SafeArea(
        child: Container(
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
                    Row(
                      children: [
                        Image.asset(
                          AssetsPath.Group3,
                          height: 30,
                          width: 30,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(width: 10),
                        const Text(
                          'Explore divine essentials for every ritual.',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontFamily: 'Manrope',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Wrap(
                      spacing: 10.0,
                      runSpacing: 10.0,
                      alignment: WrapAlignment.start,
                      children: List.generate(categories.length, (index) {
                        return StoreLandingWidget(
                          imagePath: categories[index]['image']!,
                          categoryText: categories[index]['text']!,
                          onCategorySelected: onCategorySelected,
                          isSelected:
                              selectedCategoryName == categories[index]['text'],
                        );
                      }),
                    ),
                    if (selectedCategoryName != null) ...[
                      SizedBox(height: 20),
                      Wrap(
                        runSpacing: 20.0,
                        spacing: 10.0,
                        children: List.generate(
                            categoryProducts[selectedCategoryName!]?.length ?? 0,
                            (index) {
                          return ProductListWidget(
                            categoryName: selectedCategoryName!,
                            imagePath:
                                categoryProducts[selectedCategoryName!]![index]
                                    ['image']!,
                            categoryText:
                                categoryProducts[selectedCategoryName!]![index]
                                    ['text']!,
                            productName:
                                categoryProducts[selectedCategoryName!]![index]
                                    ['productName']!,
                            amount:
                                categoryProducts[selectedCategoryName!]![index]
                                    ['amount']!,
                            offer: categoryProducts[selectedCategoryName!]![index]
                                ['offer']!,
                            price: categoryProducts[selectedCategoryName!]![index]
                                ['mrp']!,
                          );
                        }).toList(),
                      ),
                    ] else ...[
                      SizedBox(height: 20),
                      CarouselSlider.builder(
                        carouselController: carouselSliderController,
                        itemCount: newarrivals.length,
                        itemBuilder:
                            (BuildContext context, int index, int realIndex) {
                          final arrival = newarrivals[index];
                          return NewArrival(
                            image: arrival['imagePath']!,
                            discountText: arrival['discountText']!,
                            subtitle: arrival['subtitle']!, title: arrival['title']!,
                          );
                        },
                        options: CarouselOptions(
                          height: 230,
                          enlargeCenterPage: true,
                          autoPlay: true,
                          autoPlayInterval: Duration(seconds: 3),
                          autoPlayAnimationDuration: Duration(milliseconds: 800),
                          viewportFraction: 1.0,
                          initialPage: 0,
                        ),
                      ),

                      // ListView.builder(
                      //   itemCount: newarrivals.length,
                      //   itemBuilder: (context, index) {
                      //     // Get the data for each new arrival
                      //     final arrival = newarrivals[index];
                      //     return NewArrival(
                      //       discountText: arrival['discountText']!,
                      //       title: arrival['title']!,
                      //       subtitle: arrival['subtitle']!,
                      //       buttonText: arrival['buttonText']!,
                      //       image: arrival['imagePath']!,
                      //     );
                      //   },
                      // ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),

      ),
      bottomNavigationBar: const StoreSortFilterWidget(),
    );

  }
}
