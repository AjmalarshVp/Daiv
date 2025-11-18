// ignore_for_file: prefer_const_constructors

import 'package:carousel_slider/carousel_slider.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';
import 'package:daiv/module/home_screen/presentation/screen/home_screen.dart';
import 'package:daiv/module/home_screen/presentation/widgets/greeting_header.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_state.dart';
import 'package:daiv/module/pujari/presentation/arguments/puja_details_args.dart'
    show PoojaDetailArgs;
import 'package:daiv/module/pujari/presentation/arguments/puja_list_args.dart'
    show PujaListArgs;
import 'package:daiv/module/seva/presentation/widgets/seva_category_widget.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/categories/presentation/screens/arguments/more_categories_screen.dart';
import 'package:daiv/module/store/landing_page/data/model/banners_model.dart';
import 'package:daiv/module/store/landing_page/data/model/samagiri_model.dart';
import 'package:daiv/module/store/landing_page/domain/repository/store_landing_page_api_impl.dart';
import 'package:daiv/module/store/landing_page/presentation/bloc/banner/banner_bloc.dart';
import 'package:daiv/module/store/landing_page/presentation/widget/samajiri_card.dart';
import 'package:daiv/module/store/landing_page/presentation/widget/store_landing_widget.dart';
import 'package:daiv/module/store/product_details/presentation/screens/arguments/product_details_screen_args.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/product_and_category_screen_args.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/products_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/shimmer/samagri_top_shimmer.dart';
import 'package:daiv/utils/shimmer/store_landing_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

// import '../../../../../utils/common_widgets/common_border_widget.dart';
import '../../../../../utils/common_widgets/custom_border_widget.dart';

// import '../../../../../utils/common_widgets/common_border.dart';
import '../../../../astro/data/models/astro_panchang_model.dart';
import '../../../../media/presentation/widgets/daily_devotion_card.dart';
import '../../data/model/purohit_category_model.dart' show PurohitCategoryData;

class StoreLandingScreen extends StatefulWidget {
  StoreLandingScreen(
      {super.key,
      required this.panchangData,
      required this.isStoreLoading,
      required this.isPujariLoading,
      this.purohitCategories,
      this.productCategories});

  final AstroPanchang? panchangData;
  final bool isStoreLoading;
  final bool isPujariLoading;
  List<ProductCategory>? productCategories = [];
  List<PurohitCategoryData>? purohitCategories = [];

  @override
  StoreLandingScreenState createState() => StoreLandingScreenState();
}

class StoreLandingScreenState extends State<StoreLandingScreen> {
  String? selectedCategoryName;
  final ScrollController _scrollController = ScrollController();
  bool isSearchBarPinned = false;
  bool isLoadingBanner = true;
  List<CBanner> banner = [];
  int _currentBannerIndex = 0;

  // List<ProductCategory>? productCategories = [];
  // List<PurohitCategoryData>? purohitCategories = [];
  // bool isSamaGriLoading = true;
  // bool isPujariLoading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {});
    _scrollController.addListener(() {
      if (_scrollController.offset > 60 && !isSearchBarPinned) {
        setState(() => isSearchBarPinned = true);
      } else if (_scrollController.offset <= 60 && isSearchBarPinned) {
        setState(() => isSearchBarPinned = false);
      }
    });
  }

  final ValueNotifier<int> _currentIndex = ValueNotifier(0);

  final List<Map<String, String>> categories = [
    {'image': AssetsPath.category3, 'text': 'Pujari'},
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

  void updateDot(int index) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _currentIndex.value = index;
    });
  }

  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: Padding(
        padding: EdgeInsets.all(0.w),
        child: SafeArea(
          child: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (BuildContext context) =>
                    CartBloc(cartApi: CartApiImpl())..add(GetCart()),
              ),
              BlocProvider(
                create: (context) =>
                    BannerBloc(storeLandingApi: StoreLandingApiImpl())
                      ..add(GetSamaGri())
                      ..add(GetPurohit())
                      ..add(GetBanner(screenName: 'STORE')),
              ),
            ],
            child: BlocListener<BannerBloc, BannerState>(
              listener: (context, state) {
                if (state is Banners) {
                  isLoadingBanner = false;
                  banner = state.banners;
                }
                // print("..........$state.......state");
                // if (state is SamaGriList) {
                //   isSamaGriLoading = false;
                //   productCategories = state.productCategories;
                // }
                // if (state is PurohitCategoryList) {
                //   isPujariLoading = false;
                //   purohitCategories = state.purohitCategories;
                // }
              },
              child: CustomScrollView(
                controller: _scrollController,
                slivers: [
                  SliverToBoxAdapter(
                      child: GreetingHeader(
                    userName: "....",
                    panchangData: widget.panchangData,
                    isLoading: true,
                    isGreeting: true,
                  )),
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: SearchBarDelegate(isPinned: isSearchBarPinned),
                  ),

                  SliverToBoxAdapter(
                    child: BlocBuilder<CartBloc, CartState>(
                        builder: (context, state) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          0.hGap,
                          Padding(
                            padding: EdgeInsets.all(15.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GradientBorderContainer(
                                  padding: EdgeInsets.zero,
                                  width: MediaQuery.of(context).size.width /1.8,
                                  //     / width: MediaQuery.of(context).size.width / 2 -
                                  //     30.w,
                                  height: 60.h,
                                  borderRadius: 10,
                                  gradientColors: const [
                                    Color(0xFFFFEAAE),
                                    Color(0xFFCD9738)
                                  ],
                                  child: StoreLandingWidget2(
                                    imagePath: categories[0]['image']!,
                                    categoryText: categories[0]['text']!,
                                    onCategorySelected: () {
                                      context.push(Routes.pujariLandingScreen);
                                    },
                                    isPujari: false,
                                  ),
                                ),

                                // GradientBorderContainer(
                                //   padding: EdgeInsets.zero,
                                //   height: 60.h,
                                //   borderRadius: 10,
                                //   width: MediaQuery.of(context).size.width / 2 -
                                //       30.w,
                                //   gradientColors: const [
                                //     Color(0xFFFFEAAE),
                                //     Color(0xFFCD9738)
                                //   ],
                                //   child: StoreLandingWidget2(
                                //     imagePath: categories[1]['image']!,
                                //     categoryText: categories[1]['text']!,
                                //     onCategorySelected: () {
                                //       context.push(
                                //           Routes.productsAndCategoryScreen,
                                //           extra: ProductsCategoryScreenArgs(
                                //             context: context,
                                //           ));
                                //     },
                                //     isPujari: true,
                                //   ),
                                // ),

                                // StoreLandingWidget(
                                //   imagePath: categories[2]['image']!,
                                //   categoryText: categories[2]['text']!,
                                //   onCategorySelected: () {
                                //     context.push(Routes.mainCategoriesScreen,
                                //         extra: MoreCategoriesScreenArgs(
                                //             context: context));
                                //   },
                                // )
                              ],
                            ),
                          ),
                          BlocBuilder<BannerBloc, BannerState>(
                            builder: (context, state) {
                              return isLoadingBanner
                                  ? SizedBox(
                                      // height:
                                      //     MediaQuery.of(context).size.height *
                                      //         0.2,
                                      // child: Center(
                                      //     child: CircularProgressIndicator(
                                      //   color: Theme.of(context).primaryColor,
                                      // )),
                                      )
                                  : banner.isNotEmpty
                                      ? Padding(
                                          padding: EdgeInsets.only(
                                              right: 10.w,
                                              left: 10.w,
                                              bottom: 5.h),
                                          child: FlutterCarousel.builder(
                                            itemCount: banner.length,
                                            itemBuilder: (BuildContext context,
                                                int itemIndex,
                                                int pageViewIndex) {
                                              return GestureDetector(
                                                onTap: banner[itemIndex]
                                                                .redirectUrl !=
                                                            null &&
                                                        banner[itemIndex]
                                                            .redirectUrl!
                                                            .isNotEmpty
                                                    ? () {
                                                        final Uri _url =
                                                            Uri.parse(banner[
                                                                        itemIndex]
                                                                    .redirectUrl ??
                                                                "");
                                                        _launchUrl(_url);
                                                      }
                                                    : banner[itemIndex]
                                                                    .internal !=
                                                                null &&
                                                            banner[itemIndex]
                                                                .internal!
                                                        ? () {
                                                            context.push(
                                                                Routes
                                                                    .productDetailsScreen,
                                                                extra:
                                                                    ProductDetailsScreenArgs(
                                                                  productId:
                                                                      banner[itemIndex]
                                                                              .referenceId ??
                                                                          0,
                                                                  context:
                                                                      context,
                                                                  productType:
                                                                      banner[itemIndex]
                                                                              .internalCategory ??
                                                                          "",
                                                                ));
                                                          }
                                                        : () {},
                                                child: Padding(
                                                  padding:
                                                      EdgeInsets.all(4.0.w),
                                                  child: Container(
                                                    height:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.2,
                                                    decoration: BoxDecoration(
                                                        // color: Colors.red,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(15),
                                                        image: DecorationImage(
                                                            image: NetworkImage(
                                                              banner[itemIndex]
                                                                      .bannerUrl ??
                                                                  "",
                                                            ),
                                                            fit: BoxFit.fill)),
                                                  ),
                                                ),
                                              );
                                            },
                                            options: FlutterCarouselOptions(
                                              onPageChanged: (index, reason) {
                                                setState(() {
                                                  _currentBannerIndex = index;
                                                });
                                              },
                                              showIndicator: false,
                                              autoPlay: true,
                                              viewportFraction: 1,
                                              floatingIndicator: false,
                                              // showIndicator: false,
                                              indicatorMargin: 10,
                                              height: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.178,
                                              slideIndicator:
                                                  CircularSlideIndicator(
                                                slideIndicatorOptions:
                                                    SlideIndicatorOptions(
                                                  indicatorRadius: 4,
                                                  itemSpacing: 13,
                                                  currentIndicatorColor:
                                                      Theme.of(context)
                                                          .primaryColor,
                                                  indicatorBackgroundColor:
                                                      Theme.of(context)
                                                          .primaryColor
                                                          .withOpacity(0.5),
                                                  enableAnimation: true,
                                                ),
                                              ),
                                            ),
                                          ),
                                        )
                                      : const SizedBox();
                            },
                          ),

                          SizedBox(
                            height: 15.h,
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                  banner.length,
                                  (index) => AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 4),
                                    width: _currentBannerIndex == index ? 9 : 6,
                                    height:
                                        _currentBannerIndex == index ? 9 : 6,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: _currentBannerIndex == index
                                            ? Color(0xffAE6F29)
                                            : Colors.grey.shade500),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          /// till here
                          10.hGap,
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.w),
                            child: CommonSeeMoreListTile(
                              txt: "Explore puja types and book Purohit",
                              // appLocalization.exploreTemple,
                              seeMoreText: "Explore",
                              isSeeMore: true,
                              onTap: () {
                                context.push(Routes.pujariLandingScreen);

                                // context.push(
                                //   Routes.allExploreTempleScreen,
                                //   extra: exploreTemples,
                                // );
                              },
                            ),
                          ),
                          15.hGap,
                          BlocBuilder<BannerBloc, BannerState>(
                            builder: (context, state) {
                              return SizedBox(
                                height: 250.h,
                                child: widget.isPujariLoading
                                    ? StoreLandingShimmer(
                                        itemCount: 5,
                                      )
                                    : widget.purohitCategories != null &&
                                            widget.purohitCategories!.isNotEmpty
                                        ? Padding(
                                            padding: EdgeInsets.only(left: 8.w),
                                            child: ListView.builder(
                                              itemCount: widget
                                                      .purohitCategories
                                                      ?.length ??
                                                  0,
                                              scrollDirection: Axis.horizontal,
                                              itemBuilder: (context, index) {
                                                return SamajiriCardWidget(
                                                  imageUrl: widget
                                                          .purohitCategories![
                                                              index]
                                                          .imageUrl ??
                                                      "",
                                                  title: widget
                                                          .purohitCategories![
                                                              index]
                                                          .subCategoryName ??
                                                      "",
                                                  onTap: () {
                                                    context.push(
                                                      Routes.pujariDetailScreen,
                                                      extra: PoojaDetailArgs(
                                                        pujaType: widget
                                                                .purohitCategories![
                                                                    index]
                                                                .subCategoryName ??
                                                            "",
                                                        imagePath: widget
                                                                .purohitCategories![
                                                                    index]
                                                                .imageUrl ??
                                                            ""
                                                                "",
                                                        id: widget
                                                                .purohitCategories![
                                                                    index]
                                                                .subCategoryId ??
                                                            0,
                                                      ),
                                                    );
                                                    // context.push(
                                                    //   Routes
                                                    //       .pujariListLandingScreen,
                                                    //   extra: PujaListArgs(
                                                    //     categoryName:
                                                    //         purohitCategories![
                                                    //                     index]
                                                    //                 .subCategoryName ??
                                                    //             "",
                                                    //     id: purohitCategories![
                                                    //                 index]
                                                    //             .subCategoryId ??
                                                    //         0,
                                                    //   ),
                                                    // );
                                                  },
                                                  price: widget
                                                          .purohitCategories![
                                                              index]
                                                          .startingPrice
                                                          .toString() ??
                                                      "",
                                                );
                                              },
                                            ),
                                          )
                                        : SizedBox(),
                              );
                            },
                          ),
                          20.hGap,
                          // Padding(
                          //   padding: EdgeInsets.symmetric(horizontal: 8.w),
                          //   child: CommonSeeMoreListTile(
                          //     txt: "Explore puja samagri",
                          //     // appLocalization.exploreTemple,
                          //     seeMoreText: "Explore",
                          //     isSeeMore: true,
                          //     onTap: () {
                          //       context.push(Routes.productsAndCategoryScreen,
                          //           extra: ProductsCategoryScreenArgs(
                          //               context: context));
                          //     },
                          //   ),
                          // ),
                          // 15.hGap,
                          // BlocBuilder<BannerBloc, BannerState>(
                          //   builder: (context, state) {
                          //     return SizedBox(
                          //       height: 250.h,
                          //       child: widget.isStoreLoading
                          //           ? StoreLandingShimmer(
                          //               itemCount: 5,
                          //             )
                          //           : widget.productCategories != null &&
                          //                   widget.productCategories!.isNotEmpty
                          //               ? Padding(
                          //                   padding: EdgeInsets.only(left: 8.w),
                          //                   child: ListView.builder(
                          //                     itemCount: widget
                          //                             .productCategories
                          //                             ?.length ??
                          //                         0,
                          //                     scrollDirection: Axis.horizontal,
                          //                     itemBuilder: (context, index) {
                          //                       return SamajiriCardWidget(
                          //                         imageUrl: widget
                          //                                 .productCategories![
                          //                                     index]
                          //                                 .iconUrl ??
                          //                             "",
                          //                         title: widget
                          //                                 .productCategories![
                          //                                     index]
                          //                                 .name ??
                          //                             "",
                          //                         onTap: () {
                          //                           context.push(
                          //                               Routes
                          //                                   .productsAndCategoryScreen,
                          //                               extra: ProductsCategoryScreenArgs(
                          //                                   context: context,
                          //                                   id: widget
                          //                                           .productCategories![
                          //                                               index]
                          //                                           .id ??
                          //                                       0,
                          //                                   productType: widget
                          //                                           .productCategories![
                          //                                               index]
                          //                                           .productType ??
                          //                                       ""));
                          //                           // context.push(
                          //                           //     Routes
                          //                           //         .productDetailsScreen,
                          //                           //     extra: ProductDetailsScreenArgs(
                          //                           //         productId: widget
                          //                           //                 .productCategories![
                          //                           //                     index]
                          //                           //                 .id ??
                          //                           //             0,
                          //                           //         context: context,
                          //                           //         productType: widget
                          //                           //                 .productCategories![
                          //                           //                     index]
                          //                           //                 .productType ??
                          //                           //             ""));
                          //                         },
                          //                         price: widget
                          //                                 .productCategories![
                          //                                     index]
                          //                                 .startingPrice
                          //                                 .toString() ??
                          //                             "",
                          //                       );
                          //                     },
                          //                   ),
                          //                 )
                          //               : SizedBox(),
                          //     );
                          //   },
                          // ),

                          50.hGap,
                          // BlocProvider(
                          //   create: (BuildContext context) => BannerBloc(
                          //       storeLandingApi: StoreLandingApiImpl())
                          //     ..add(GetBanner()),
                          //   child: BlocBuilder<BannerBloc, BannerState>(
                          //       builder: (context, state) {
                          //     if (state is Banners) {
                          //       return Column(
                          //         children: [
                          //           CarouselSlider.builder(
                          //             itemCount: state.data.banners.length,
                          //             itemBuilder: (BuildContext context,
                          //                 int index, int realIndex) {
                          //               final BannerModel banner =
                          //                   state.data.banners[index];
                          //               updateDot(index);
                          //
                          //               return GestureDetector(
                          //                 onTap: () {
                          //                   if (state.data.banners[index]
                          //                           .subCategoryId !=
                          //                       null) {
                          //                     context.push(
                          //                       Routes.productsScreen,
                          //                       extra: ProductsScreenArgs(
                          //                           context: context,
                          //                           subCategoryId: state
                          //                               .data
                          //                               .banners[index]
                          //                               .subCategoryId!,
                          //                           name: 'Products'),
                          //                     );
                          //                   }
                          //                 },
                          //                 child: Image.network(
                          //                   banner.image,
                          //                   errorBuilder: (context, _, __) {
                          //                     return const SizedBox();
                          //                   },
                          //                   loadingBuilder:
                          //                       (context, child, __) {
                          //                     return SizedBox(
                          //                       child: child,
                          //                     );
                          //                   },
                          //                 ),
                          //               );
                          //             },
                          //             options: CarouselOptions(
                          //               height: 230.h,
                          //               enlargeCenterPage: true,
                          //               autoPlay: true,
                          //               autoPlayInterval:
                          //                   const Duration(seconds: 3),
                          //               autoPlayAnimationDuration:
                          //                   const Duration(
                          //                       milliseconds: 800),
                          //               viewportFraction: 1.0,
                          //               initialPage: 0,
                          //             ),
                          //           ),
                          //           10.hGap,
                          //           ValueListenableBuilder(
                          //             valueListenable: _currentIndex,
                          //             builder: (context, value, _) {
                          //               return Row(
                          //                 mainAxisAlignment:
                          //                     MainAxisAlignment.center,
                          //                 children: List.generate(
                          //                     state.data.banners.length,
                          //                     (index) {
                          //                   return Container(
                          //                     margin: const EdgeInsets
                          //                         .symmetric(
                          //                         horizontal: 4.0),
                          //                     width: value == index
                          //                         ? 12.0
                          //                         : 8.0,
                          //                     height: 8.0,
                          //                     decoration: BoxDecoration(
                          //                       color: value == index
                          //                           ? const Color(
                          //                               0xFF8C5E26)
                          //                           : Colors.grey,
                          //                       shape: BoxShape.circle,
                          //                     ),
                          //                   );
                          //                 }),
                          //               );
                          //             },
                          //           ),
                          //         ],
                          //       );
                          //     } else {
                          //       return const StoreCardDiolog();
                          //     }
                          //   }),
                          // )
                        ],
                      );
                    }),
                  )
                  // CustomScaffold(
                  //   body: BlocBuilder<CartBloc, CartState>(builder: (context, state) {
                  //     return Container(
                  //       // decoration: const BoxDecoration(
                  //       //   image: DecorationImage(
                  //       //     image: AssetImage(AssetsPath.bg),
                  //       //     fit: BoxFit.cover,
                  //       //   ),
                  //       // ),
                  //       child: Padding(
                  //         padding: const EdgeInsets.all(16.0),
                  //         child: SafeArea(
                  //           child: SingleChildScrollView(
                  //             child: Column(
                  //               crossAxisAlignment: CrossAxisAlignment.start,
                  //               mainAxisSize: MainAxisSize.min,
                  //               children: [
                  //                 Row(
                  //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //                   children: [
                  //                     StoreLandingWidget(
                  //                       imagePath: categories[0]['image']!,
                  //                       categoryText: categories[0]['text']!,
                  //                       onCategorySelected: () {
                  //                         context.push(Routes.pujariLandingScreen);
                  //                       },
                  //                     ),
                  //                     StoreLandingWidget(
                  //                       imagePath: categories[1]['image']!,
                  //                       categoryText: categories[1]['text']!,
                  //                       onCategorySelected: () {
                  //                         context.push(Routes.productsAndCategoryScreen,
                  //                             extra: ProductsCategoryScreenArgs(
                  //                                 context: context));
                  //                       },
                  //                     ),
                  //                     StoreLandingWidget(
                  //                       imagePath: categories[2]['image']!,
                  //                       categoryText: categories[2]['text']!,
                  //                       onCategorySelected: () {
                  //                         context.push(Routes.mainCategoriesScreen,
                  //                             extra: MoreCategoriesScreenArgs(
                  //                                 context: context));
                  //                       },
                  //                     )
                  //                   ],
                  //                 ),
                  //                 20.hGap,
                  //                 BlocProvider(
                  //                   create: (BuildContext context) => BannerBloc(
                  //                       storeLandingApi: StoreLandingApiImpl())
                  //                     ..add(GetBanner()),
                  //                   child: BlocBuilder<BannerBloc, BannerState>(
                  //                       builder: (context, state) {
                  //                     if (state is Banners) {
                  //                       return Column(
                  //                         children: [
                  //                           CarouselSlider.builder(
                  //                             itemCount: state.data.banners.length,
                  //                             itemBuilder: (BuildContext context,
                  //                                 int index, int realIndex) {
                  //                               final BannerModel banner =
                  //                                   state.data.banners[index];
                  //                               updateDot(index);
                  //
                  //                               return GestureDetector(
                  //                                 onTap: () {
                  //                                   if (state.data.banners[index]
                  //                                           .subCategoryId !=
                  //                                       null) {
                  //                                     context.push(
                  //                                       Routes.productsScreen,
                  //                                       extra: ProductsScreenArgs(
                  //                                           context: context,
                  //                                           subCategoryId: state
                  //                                               .data
                  //                                               .banners[index]
                  //                                               .subCategoryId!,
                  //                                           name: 'Products'),
                  //                                     );
                  //                                   }
                  //                                 },
                  //                                 child: Image.network(
                  //                                   banner.image,
                  //                                   errorBuilder: (context, _, __) {
                  //                                     return const SizedBox();
                  //                                   },
                  //                                   loadingBuilder:
                  //                                       (context, child, __) {
                  //                                     return SizedBox(
                  //                                       child: child,
                  //                                     );
                  //                                   },
                  //                                 ),
                  //                               );
                  //                             },
                  //                             options: CarouselOptions(
                  //                               height: 230.h,
                  //                               enlargeCenterPage: true,
                  //                               autoPlay: true,
                  //                               autoPlayInterval:
                  //                                   const Duration(seconds: 3),
                  //                               autoPlayAnimationDuration:
                  //                                   const Duration(milliseconds: 800),
                  //                               viewportFraction: 1.0,
                  //                               initialPage: 0,
                  //                             ),
                  //                           ),
                  //                           10.hGap,
                  //                           ValueListenableBuilder(
                  //                             valueListenable: _currentIndex,
                  //                             builder: (context, value, _) {
                  //                               return Row(
                  //                                 mainAxisAlignment:
                  //                                     MainAxisAlignment.center,
                  //                                 children: List.generate(
                  //                                     state.data.banners.length,
                  //                                     (index) {
                  //                                   return Container(
                  //                                     margin:
                  //                                         const EdgeInsets.symmetric(
                  //                                             horizontal: 4.0),
                  //                                     width:
                  //                                         value == index ? 12.0 : 8.0,
                  //                                     height: 8.0,
                  //                                     decoration: BoxDecoration(
                  //                                       color: value == index
                  //                                           ? const Color(0xFF8C5E26)
                  //                                           : Colors.grey,
                  //                                       shape: BoxShape.circle,
                  //                                     ),
                  //                                   );
                  //                                 }),
                  //                               );
                  //                             },
                  //                           ),
                  //                         ],
                  //                       );
                  //                     } else {
                  //                       return const StoreCardDiolog();
                  //                     }
                  //                   }),
                  //                 )
                  //               ],
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //     );
                  //   }),
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
