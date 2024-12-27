import 'package:carousel_slider/carousel_slider.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/widgets/cart_icon.dart';
import 'package:daiv/module/store/categories/presentation/screens/arguments/more_categories_screen.dart';
import 'package:daiv/module/store/landing_page/data/model/banners_model.dart';
import 'package:daiv/module/store/landing_page/domain/repository/store_landing_page_api_impl.dart';
import 'package:daiv/module/store/landing_page/presentation/bloc/banner/banner_bloc.dart';
import 'package:daiv/module/store/landing_page/presentation/widget/store_landing_widget.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/product_and_category_screen_args.dart';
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
                            onCategorySelected: () {
                              context.push(Routes.pujariLandingScreen);
                            },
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
                      BlocProvider(
                        create: (BuildContext context) =>
                            BannerBloc(storeLandingApi: StoreLandingApiImpl())
                              ..add(GetBanner()),
                        child: BlocBuilder<BannerBloc, BannerState>(
                            builder: (context, state) {
                          if (state is Banners) {
                            return CarouselSlider.builder(
                              carouselController: carouselSliderController,
                              itemCount: state.data.banners.length,
                              itemBuilder: (BuildContext context, int index,
                                  int realIndex) {
                                final BannerModel banner =
                                    state.data.banners[index];
                                return Image.network(
                                  banner.image,
                                  errorBuilder: (context, _, __) {
                                    return const SizedBox();
                                  },
                                  loadingBuilder: (context, child, __) {
                                    return SizedBox(
                                      child: child,
                                    );
                                  },
                                );
                              },
                              options: CarouselOptions(
                                height: 230,
                                enlargeCenterPage: true,
                                autoPlay: true,
                                autoPlayInterval: const Duration(seconds: 3),
                                autoPlayAnimationDuration:
                                    const Duration(milliseconds: 800),
                                viewportFraction: 1.0,
                                initialPage: 0,
                              ),
                            );
                          } else {
                            return const SizedBox();
                          }
                        }),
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
