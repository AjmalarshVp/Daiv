import 'package:carousel_slider/carousel_slider.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/widgets/cart_icon.dart';
import 'package:daiv/module/store/categories/presentation/screens/arguments/more_categories_screen.dart';
import 'package:daiv/module/store/landing_page/presentation/widget/store_landing_widget.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/product_and_category_screen_args.dart';
import 'package:daiv/module/store_module/presentation/widget/new_arrival_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class StoreLandingScreen extends StatefulWidget {
  const StoreLandingScreen({super.key});

  @override
  StoreLandingScreenState createState() => StoreLandingScreenState();
}

class StoreLandingScreenState extends State<StoreLandingScreen> {
  String? selectedCategoryName;
  CarouselSliderController carouselSliderController =
      CarouselSliderController();

  final List<Map<String, String>> categories = [
    {'image': AssetsPath.idols, 'text': 'Pujari'},
    {'image': AssetsPath.kit, 'text': 'Samagri'},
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
    'More': [
      {
        'image':
            'https://m.media-amazon.com/images/I/71X5kaIkAXL._AC_UF894,1000_QL80_.jpg',
        'text': '4.9(1205) Ratings',
        'productName': 'Kalasha kit',
        'amount': '₹700',
        'offer': '50% OFF',
        'mrp': '160',
      },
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
    return BlocProvider(
      create: (BuildContext context) =>
          CartBloc(cartApi: CartApiImpl())..add(GetCart()),
      child: CustomScaffold(
        appBar: CustomAppBar(
          title: 'Hi, Ashwika!!',
          leadingWidget: Container(
            width: 44,
            height: 44,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(
                  'https://engineering.unl.edu/images/staff/Kayla-Person.jpg',
                ),
              ),
            ),
          ),
          action: [
            CustomSvgIcons(icon: SvgIcons.searchIcon),
            15.wGap,
            CustomSvgIcons(
              icon: SvgIcons.favIcon,
              color: const Color(0xff67687c),
            ),
            15.wGap,
            const CartIcon(),
            15.wGap,
          ],
        ),
        body: BlocBuilder<CartBloc, CartState>(builder: (context, state) {
          return Container(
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
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          StoreLandingWidget(
                            imagePath: categories[0]['image']!,
                            categoryText: categories[0]['text']!,
                            onCategorySelected: () {},
                          ),
                          StoreLandingWidget(
                            imagePath: categories[1]['image']!,
                            categoryText: categories[1]['text']!,
                            onCategorySelected: () {
                              context.push(Routes.productsAndCategoryScreen,
                                  extra: ProductsCategoryScreenArgs(
                                      context: context));
                            },
                          ),
                          StoreLandingWidget(
                            imagePath: categories[2]['image']!,
                            categoryText: categories[2]['text']!,
                            onCategorySelected: () {
                              context.push(Routes.mainCategoriesScreen,
                                  extra: MoreCategoriesScreenArgs(
                                      context: context));
                            },
                          )
                        ],
                      ),
                      20.hGap,
                      CarouselSlider.builder(
                        carouselController: carouselSliderController,
                        itemCount: newarrivals.length,
                        itemBuilder:
                            (BuildContext context, int index, int realIndex) {
                          final arrival = newarrivals[index];
                          return NewArrival(
                            image: arrival['imagePath']!,
                            discountText: arrival['discountText']!,
                            subtitle: arrival['subtitle']!,
                            title: arrival['title']!,
                          );
                        },
                        options: CarouselOptions(
                          height: 230,
                          enlargeCenterPage: true,
                          autoPlay: true,
                          autoPlayInterval: Duration(seconds: 3),
                          autoPlayAnimationDuration:
                              Duration(milliseconds: 800),
                          viewportFraction: 1.0,
                          initialPage: 0,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
