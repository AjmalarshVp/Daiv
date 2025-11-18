import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/screens/arguments/cart_screen_args.dart'
    show CartScreenArgs;
import 'package:daiv/module/store/cart/presentation/widgets/cart_icon.dart';
import 'package:daiv/module/store/categories/data/model/categories_model.dart';
import 'package:daiv/module/store/categories/domain/repositories/category_api_impl.dart';
import 'package:daiv/module/store/categories/presentation/bloc/category/category_bloc.dart';
import 'package:daiv/module/store/categories/presentation/screens/arguments/more_categories_screen.dart';
import 'package:daiv/module/store/favourite/domain/repositories/favourite_api_impl.dart';
import 'package:daiv/module/store/favourite/presentation/bloc/favourite_bloc.dart';
import 'package:daiv/module/store/favourite/presentation/screens/arguments/favourite_screen_args.dart';
import 'package:daiv/module/store/landing_page/domain/repository/store_landing_page_api_impl.dart'
    show StoreLandingApiImpl;
import 'package:daiv/module/store/landing_page/presentation/bloc/banner/banner_bloc.dart';
import 'package:daiv/module/store/landing_page/presentation/widget/store_landing_widget.dart';
import 'package:daiv/module/store/products/domain/repositories/product_api_impl.dart';
import 'package:daiv/module/store/products/presentation/bloc/products/products_bloc.dart';
import 'package:daiv/module/store/products/presentation/widgets/category_widget.dart';
import 'package:daiv/module/store/products/presentation/widgets/product_grids_widget.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/bloc/sort_and_filter/sort_and_filter_bloc.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/widgets/product_sort_widget.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/widgets/store_sort_filter_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/shimmer/samagri_top_shimmer.dart';
import 'package:daiv/widget/shimmer_grid_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/network/auth_service.dart';
import '../../../../../utils/common_widgets/login_prompt_dialog.dart';
import '../../../../store_module/data/model/product_category_model.dart'
    show ProductCategory;
import '../../../landing_page/data/model/samagiri_model.dart';
import '../../../sort_and_filter/presentation/screens/store_filter_screen.dart';
import 'arguments/product_and_category_screen_args.dart';

class ProductsAndCategoryScreen extends StatefulWidget {
  const ProductsAndCategoryScreen({super.key, required this.args});

  final ProductsCategoryScreenArgs args;

  @override
  State<ProductsAndCategoryScreen> createState() =>
      _ProductsAndCategoryScreenState();
}

class _ProductsAndCategoryScreenState extends State<ProductsAndCategoryScreen>
    with SingleTickerProviderStateMixin {
  int productsLength = 25;
  BuildContext? favouriteContext;
  int selectedIndex = -1;
  late ProductsBloc productsBloc;
  List<ProductCategory> content = [];
  bool isProduct = false;
  int categoryId = 0;
  Map<String, dynamic> selectedFilters = {};
  ValueNotifier<SelectedCategoryModel> selectedCategory =
      ValueNotifier(const SelectedCategoryModel(id: 0, type: ""));

  // ValueNotifier<int> selectedCategory = ValueNotifier(-1);
  // ValueNotifier<String> selectedCategoryType = ValueNotifier("");
  final List<String> sortingValue = [
    "Recommended",
    "New Arrivals",
    "Popularity",
    "Customer Rating",
    "Price (Low to High)",
    "Price (High to Low)"
  ];

  final List<String> sortingKey = [
    "RECOMMENDED",
    "NEW_ARRIVALS",
    "POPULARITY",
    "CUSTOMER_RATING",
    "PRICE_LOW",
    "PRICE_HIGH"
  ];
  late CategoryBloc categoryBloc;
  late BannerBloc _bannerBloc;

  bool hasLoadedCategories = false;
  List<ProductCategory>? productCategories = [];
  bool isSamaGriLoading = true;
  bool isPujariLoading = true;

  @override
  void initState() {
    productsBloc = ProductsBloc(productApi: ProductApiImpl());
    _bannerBloc = BannerBloc(storeLandingApi: StoreLandingApiImpl())
      ..add(GetSamaGri());
    categoryBloc = CategoryBloc(categoryApi: CategoryApiImpl());

    if (!hasLoadedCategories) {
      hasLoadedCategories = true;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return MultiBlocProvider(
      providers: [
        // BlocProvider(
        //     create: (_) => CartBloc(cartApi: CartApiImpl())..add(GetCart())),

        BlocProvider.value(
            value: BlocProvider.of<CartBloc>(widget.args.context)
              ..add(GetCart())),
        BlocProvider(create: (_) => categoryBloc),
        BlocProvider(create: (_) => _bannerBloc),
        BlocProvider(create: (_) => productsBloc),
        BlocProvider(create: (_) => SortAndFilterBloc()),
        BlocProvider(
            create: (_) => FavouriteBloc(favouriteApi: FavouriteApiImpl())),
      ],
      child: SafeArea(
        top: false,
        child: CustomScaffold(
          appBar: CustomAppBar(
            title: "Samagri",
            action: [
              CustomSvgIcons(onTap: () {}, icon: SvgIcons.searchIcon),
              10.wGap,
              CustomSvgIcons(
                onTap: () {
                  context
                      .push(Routes.eCommFavouriteScreen,
                          extra: FavouriteScreenArgs(
                              context: favouriteContext, bloc: productsBloc))
                      .then(
                    (value) {
                      productsBloc.add(GetProductsByCategory(
                        categoryId: selectedCategory.value.id,
                        isProduct: isProduct,
                      ));
                    },
                  );
                },
                icon: SvgIcons.favIcon,
                color: const Color(0xff67687c),
              ),
              10.wGap,
              GestureDetector(
                onTap: () async {
                  if (!AuthService.isLoggedIn) {
                    showLoginPromptDialog(context);
                  } else {
                    final result = await context.push(
                      Routes.cartScreen,
                      extra: CartScreenArgs(context: context),
                    );

                    // When you return from Cart screen
                    if (result == true) {
                      print(".........calling............");
                      // context.read<CartBloc>().add(GetCart());

                      productsBloc.add(GetProductsByCategory(
                        categoryId: selectedCategory.value.id,
                        isProduct: isProduct,
                      ));
                    }
                  }
                },

                // onTap: () => !AuthService.isLoggedIn
                //     ? showLoginPromptDialog(context)
                //     : context.push(Routes.cartScreen,
                //         extra: CartScreenArgs(context: context)),
                child: SizedBox(
                  height: 32.h,
                  width: 32.w,
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      CustomSvgIcons(
                        icon: SvgIcons.cart_icon,
                      ),
                      BlocBuilder<CartBloc, CartState>(
                        buildWhen: (previous, current) {
                          return current is Cart;
                        },
                        builder: (context, state) {
                          if (state is Cart &&
                              state.data.cartItems.isNotEmpty) {
                            return Positioned(
                              top: 0,
                              right: 5.w,
                              child: Container(
                                height: 18.h,
                                width: 18.w,
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xff810000)),
                                child: Text(
                                  '${state.data.cartItems.length}',
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "CabinetGrotesk"),
                                ),
                              ),
                            );
                          }
                          return const SizedBox();
                        },
                      ),
                    ],
                  ),
                ),
              ),
              // CartIcon(),
              10.wGap,
            ],
          ),
          body: SafeArea(
            child: BlocListener<BannerBloc, BannerState>(
              listener: (context, state) {
                if (state is SamaGriList) {
                  isSamaGriLoading = false;
                  productCategories = state.productCategories;

                  selectedCategory.value = SelectedCategoryModel(
                    id: productCategories?.first.id ?? 0,
                    type: productCategories?.first.productType ?? "",
                  );

                  context.read<ProductsBloc>().add(GetProductsByCategory(
                        categoryId: selectedCategory.value.id,
                        isProduct: false,
                      ));
                }
              },
              child: Column(
                children: [
                  5.hGap,
                  BlocBuilder<BannerBloc, BannerState>(
                      builder: (context, state) {
                    if (state is SamaGriList &&
                        state.productCategories != null) {
                      content = state.productCategories!;
                      return Padding(
                        padding: EdgeInsets.only(left: 17.w),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(
                              content.length,
                              (index) =>
                                  ValueListenableBuilder<SelectedCategoryModel>(
                                valueListenable: selectedCategory,
                                builder: (_, value, __) => GestureDetector(
                                  onTap: () {
                                    // selectedCategory.value =
                                    //     content[index].id ?? 0;
                                    // selectedCategoryType.value =
                                    //     content[index].productType ?? "";

                                    selectedCategory.value =
                                        SelectedCategoryModel(
                                      id: content[index].id ?? 0,
                                      type: content[index].productType ?? "",
                                    );

                                    context
                                        .read<SortAndFilterBloc>()
                                        .add(ClearFilters());
                                    context.read<ProductsBloc>().add(
                                          GetProductsByCategory(
                                            categoryId: content[index].id ?? 0,
                                            isProduct:
                                                index == 0 ? false : true,
                                          ),
                                        );
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.only(right: 10.w),
                                    child: CategoryWidget(
                                      imagePath: content[index].iconUrl ?? "",
                                      categoryText: content[index].name ?? "",
                                      isSelected:
                                          value.id == content[index].id &&
                                              value.type ==
                                                  content[index].productType,
                                    ),
                                  ),
                                ),
                              ),
                            )..add(
                                StoreLandingWidget(
                                  imagePath: AssetsPath.more,
                                  categoryText: "More",
                                  onCategorySelected: () {
                                    context.push(Routes.mainCategoriesScreen,
                                        extra: MoreCategoriesScreenArgs(
                                            context: widget.args.context));
                                  },
                                ),
                              ),
                          ),
                        ),
                      );
                    }
                    return SamagriTopShimmer();
                  }),
                  20.hGap,
                  Expanded(
                    child: BlocBuilder<ProductsBloc, ProductsState>(
                      builder: (context, state) {
                        favouriteContext = context;

                        if (state is Products) {
                          if (state.data.content != null &&
                              state.data.content!.isNotEmpty) {
                            isProduct = state.data.content!.first.productType ==
                                "PRODUCT";

                            List<int> favList = state.data.content!
                                .where((item) => item.favourite == true)
                                .map((item) => item.productId)
                                .toList();

                            return ProductGridsWidget(
                              data: state.data,
                              isScrollable: true,
                              bloc: productsBloc,
                              favList: favList,
                              context: widget.args.context,
                              onFavUpdated: () {
                                productsBloc.add(GetProductsByCategory(
                                  categoryId: selectedCategory.value.id,
                                  isProduct: isProduct,
                                ));
                              },
                            );
                          } else {
                            return const Center(
                              child: Text("No products available"),
                            );
                          }
                          //   isProduct =
                          //       state.data.content?.first.productType == "PRODUCT";
                          //   List<int> favList = state.data.content!
                          //       .where((item) => item.favourite == true)
                          //       .map((item) => item.productId)
                          //       .toList();
                          //
                          //   return ProductGridsWidget(
                          //     data: state.data,
                          //     isScrollable: true,
                          //     bloc: productsBloc,
                          //     favList: favList,
                          //     context: widget.args.context,
                          //   );
                        }

                        if (state is ProductError) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text(state.errorMessage),
                            ),
                          );
                        }

                        return const ShimmerGridWidget(
                          itemCount: 4,
                        );
                      },
                    ),
                  )
                ],
              ),
            ),
          ),
          bottomNavigationBar: BlocBuilder<ProductsBloc, ProductsState>(
            builder: (context, state) {
              if (state is Products) {
                return Container(
                  height: 60.h,
                  decoration: BoxDecoration(
                    color: themeData
                        .extension<CustomColors>()!
                        .blackColor
                        .secondColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 2.0,
                        offset: const Offset(0, -1),
                      )
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildActionButton("Sort", SvgIcons.sortingIcon, () {
                        _showCustomBottomSheet(
                          context,
                          MediaQuery.of(context).size.height / 1.9.h,
                          ListView.builder(
                            itemCount: sortingValue.length,
                            itemBuilder: (context, index) => ListTile(
                              leading: Container(
                                height: 18,
                                width: 20,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      color: const Color(0xffcd9738)),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  selectedIndex == index ? Icons.circle : null,
                                  color: const Color(0xffcd9738),
                                  size: 15,
                                ),
                              ),
                              title: Text(
                                sortingValue[index],
                                style: const TextStyle(fontSize: 13),
                              ),
                              onTap: () {
                                productsBloc.add(GetProductsByCategory(
                                  categoryId: selectedCategory.value.id,
                                  isProduct: index == 0 ? false : true,
                                  sortBy: sortingKey[index],
                                ));
                                selectedIndex = index;
                                context.pop();
                              },
                            ),
                          ),
                          true,
                        );
                      }),
                      Container(
                          height: 30, width: 2, color: Colors.grey.shade300),
                      _buildActionButton("Filter", SvgIcons.filterIcon,
                          () async {
                        final result = await showModalBottomSheet(
                          isScrollControlled: true,
                          context: context,
                          builder: (_) => StoreFilterScreen(
                            bloc: productsBloc,
                            categoryId: selectedCategory.value.id,
                            isProduct: isProduct,
                            isCategory: true,
                            filtersValues: selectedFilters,
                          ),
                        );
                        if (result != null && result["filters"] != null) {
                          selectedFilters = result["filters"];
                          // productsBloc.add(GetProductsByCategory(
                          //   categoryId: selectedCategory.value,
                          //   isProduct: isProduct,
                          //   sortBy: sortingKey[index],
                          //   filters: selectedFilters,
                          // ));
                        }
                      }),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}

class SelectedCategoryModel {
  final int id;
  final String type;

  const SelectedCategoryModel({
    required this.id,
    required this.type,
  });
}

// class ProductsAndCategoryScreen extends StatefulWidget {
//   const ProductsAndCategoryScreen({super.key, required this.args});
//
//   final ProductsCategoryScreenArgs args;
//
//   @override
//   State<ProductsAndCategoryScreen> createState() =>
//       _ProductsAndCategoryScreenState();
// }
//
// class _ProductsAndCategoryScreenState extends State<ProductsAndCategoryScreen>
//     with SingleTickerProviderStateMixin {
//   int productsLength = 25;
//   BuildContext? favouriteContext;
//   int selectedIndex = -1;
//   late ProductsBloc productsBloc;
//   List<ProductCategory> content = [];
//   bool isProduct = false;
//   int categoryId = 0;
//
//   ValueNotifier<int> selectedCategory = ValueNotifier(-1);
//   final List<String> sortingValue = [
//     "Recommended",
//     "New Arrivals",
//     "Popularity",
//     "Customer Rating",
//     "Price (Low to High)",
//     "Price (High to Low)"
//   ];
//
//   final List<String> sortingKey = [
//     "RECOMMENDED",
//     "NEW_ARRIVALS",
//     "POPULARITY",
//     "CUSTOMER_RATING",
//     "PRICE_LOW",
//     "PRICE_HIGH"
//   ];
//   late CategoryBloc categoryBloc;
//   late BannerBloc _bannerBloc;
//
//   bool hasLoadedCategories = false;
//   List<ProductCategory>? productCategories = [];
//   bool isSamaGriLoading = true;
//   bool isPujariLoading = true;
//
//   @override
//   void initState() {
//     productsBloc = ProductsBloc(productApi: ProductApiImpl());
//
//     _bannerBloc = BannerBloc(storeLandingApi: StoreLandingApiImpl())
//       ..add(GetSamaGri());
//     categoryBloc = CategoryBloc(categoryApi: CategoryApiImpl());
//
//     //   ..add(GetCategories());
//
//     // categoryBloc = CategoryBloc(categoryApi: CategoryApiImpl());
//
//     if (!hasLoadedCategories) {
//       // categoryBloc.add(GetCategories());
//       hasLoadedCategories = true;
//     }
//     super.initState();
//   }
//   @override
//   Widget build(BuildContext context) {
//     final themeData = Theme.of(context);
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider.value(
//           value: BlocProvider.of<CartBloc>(widget.args.context)..add(GetCart()),
//         ),
//         BlocProvider(create: (BuildContext context) => categoryBloc),
//         BlocProvider(create: (BuildContext context) => _bannerBloc),
//       ],
//       child: CustomScaffold(
//         appBar: CustomAppBar(
//           title: "Samagri",
//           action: [
//             CustomSvgIcons(onTap: () {}, icon: SvgIcons.searchIcon),
//             20.wGap,
//             CustomSvgIcons(
//               onTap: () {
//                 context.push(Routes.eCommFavouriteScreen,
//                     extra: FavouriteScreenArgs(context: favouriteContext));
//               },
//               icon: SvgIcons.favIcon,
//               color: const Color(0xff67687c),
//             ),
//             20.wGap,
//             const CartIcon(),
//             20.wGap,
//           ],
//         ),
//         body: MultiBlocProvider(
//           providers: [
//             BlocProvider(create: (BuildContext context) => productsBloc),
//             BlocProvider(create: (BuildContext context) => SortAndFilterBloc()),
//             BlocProvider(create: (BuildContext context) => FavouriteBloc(favouriteApi: FavouriteApiImpl())),
//             BlocProvider.value(value: BlocProvider.of<CartBloc>(widget.args.context)),
//             // BlocProvider(create: (BuildContext context) => productsBloc
//               // ProductsBloc(productApi: ProductApiImpl()),
//             // ),
//           ],
//           child: SafeArea(
//             child: BlocListener<BannerBloc, BannerState>(
//               listener: (context, state) {
//                 if (state is SamaGriList) {
//                   isSamaGriLoading = false;
//                   productCategories = state.productCategories;
//                   selectedCategory.value = productCategories?.first.id ?? 0;
//
//                   context.read<ProductsBloc>().add(GetProductsByCategory(
//                     categoryId: selectedCategory.value,
//                     isProduct: false,
//                   ));
//                 }
//               },
//               child: ListView(
//                 padding: EdgeInsets.only(bottom: 80.h),
//                 children: [
//                   10.hGap,
//                   BlocBuilder<BannerBloc, BannerState>(builder: (context, state) {
//                     if (state is SamaGriList && state.productCategories != null) {
//                       content = state.productCategories!;
//                       return Padding(
//                         padding: EdgeInsets.symmetric(horizontal: 17.w),
//                         child: SingleChildScrollView(
//                           scrollDirection: Axis.horizontal,
//                           child: Row(
//                             children: List.generate(
//                               content.length,
//                                   (index) => ValueListenableBuilder<int>(
//                                 valueListenable: selectedCategory,
//                                 builder: (_, value, __) => GestureDetector(
//                                   onTap: () {
//                                     selectedCategory.value = content[index].id ?? 0;
//                                     BlocProvider.of<SortAndFilterBloc>(context).add(ClearFilters());
//                                     BlocProvider.of<ProductsBloc>(context).add(
//                                       GetProductsByCategory(
//                                         categoryId: content[index].id ?? 0,
//                                         isProduct: index == 0 ? false : true,
//                                       ),
//                                     );
//                                   },
//                                   child: Padding(
//                                     padding: const EdgeInsets.only(right: 15),
//                                     child: CategoryWidget(
//                                       imagePath: content[index].iconUrl ?? "",
//                                       categoryText: content[index].name ?? "",
//                                       isSelected: selectedCategory.value == content[index].id,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             )
//                               ..add(
//                                 StoreLandingWidget(
//                                   imagePath: AssetsPath.more,
//                                   categoryText: "More",
//                                   onCategorySelected: () {
//                                     context.push(Routes.mainCategoriesScreen,
//                                         extra: MoreCategoriesScreenArgs(context: widget.args.context));
//                                   },
//                                 ),
//                               ),
//                           ),
//                         ),
//                       );
//                     }
//                     return const SizedBox.shrink();
//                   }),
//                   20.hGap,
//                   BlocBuilder<ProductsBloc, ProductsState>(builder: (context, state) {
//                     favouriteContext = context;
//
//                     if (state is Products) {
//                       isProduct = state.data.content?.first.productType == "PRODUCT";
//                       List<int> favList = state.data.content!
//                           .where((item) => item.favourite == true)
//                           .map((item) => item.productId)
//                           .toList();
//
//                       return ProductGridsWidget(
//                         data: state.data,
//                         isScrollable: false,
//                         bloc: productsBloc,
//                         favList: favList,
//                         context: widget.args.context,
//                       );
//                     }
//
//                     if (state is ProductError) {
//                       return Padding(
//                         padding: const EdgeInsets.all(16.0),
//                         child: Text(state.errorMessage),
//                       );
//                     }
//
//                     return const Center(child: CircularProgressIndicator());
//                   }),
//                 ],
//               ),
//             ),
//           ),
//         ),
//         bottomNavigationBar: BlocBuilder<ProductsBloc, ProductsState>(
//           builder: (context, state) {
//             if (state is Products) {
//               return Container(
//                 height: 60.h,
//                 decoration: BoxDecoration(
//                   color: themeData.extension<CustomColors>()!.blackColor.secondColor,
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.shade300,
//                       blurRadius: 2.0,
//                       offset: const Offset(0, -1),
//                     )
//                   ],
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     _buildActionButton("Sort", SvgIcons.sortingIcon, () {
//                       _showCustomBottomSheet(
//                         context,
//                         MediaQuery.of(context).size.height / 2,
//                         ListView.builder(
//                           itemCount: sortingValue.length,
//                           itemBuilder: (context, index) => ListTile(
//                             leading: Container(
//                               height: 18,
//                               width: 20,
//                               decoration: BoxDecoration(
//                                 border: Border.all(color: const Color(0xffcd9738)),
//                                 shape: BoxShape.circle,
//                               ),
//                               child: Icon(
//                                 selectedIndex == index ? Icons.circle : null,
//                                 color: const Color(0xffcd9738),
//                                 size: 15,
//                               ),
//                             ),
//                             title: Text(sortingValue[index]),
//                             onTap: () {
//                               productsBloc.add(GetProductsByCategory(
//                                 categoryId: selectedCategory.value,
//                                 isProduct: index == 0 ? false : true,
//                                 sortBy: sortingKey[index],
//                               ));
//                               selectedIndex = index;
//                               context.pop();
//                             },
//                           ),
//                         ),
//                         true,
//                       );
//                     }),
//                     Container(height: 30, width: 2, color: Colors.grey.shade300),
//                     _buildActionButton("Filter", SvgIcons.filterIcon, () {
//                       showModalBottomSheet(
//                         isScrollControlled: true,
//                         context: context,
//                         builder: (_) => StoreFilterScreen(
//                           bloc: productsBloc,
//                           categoryId: selectedCategory.value,
//                           isProduct: isProduct,
//                           isCategory: true,
//                         ),
//                       );
//                     }),
//                   ],
//                 ),
//               );
//             }
//             return const SizedBox.shrink();
//           },
//         ),
//       ),
//     );
//   }

// @override
// Widget build(BuildContext context) {
//   final themeData = Theme.of(context);
//   return MultiBlocProvider(
//     providers: [
//       BlocProvider.value(
//         value: BlocProvider.of<CartBloc>(widget.args.context)..add(GetCart()),
//       ),
//       // BlocProvider(
//       //   create: (context) => SubjectBloc(),
//       // ),
//
//       BlocProvider(create: (BuildContext context) => categoryBloc),
//       BlocProvider(create: (BuildContext context) => _bannerBloc),
//     ],
//     child: CustomScaffold(
//       appBar: CustomAppBar(
//         title: "Samagri",
//         action: [
//           CustomSvgIcons(
//             onTap: () {},
//             icon: SvgIcons.searchIcon,
//           ),
//           20.wGap,
//           CustomSvgIcons(
//             onTap: () {
//               context.push(Routes.eCommFavouriteScreen,
//                   extra: FavouriteScreenArgs(context: favouriteContext));
//             },
//             icon: SvgIcons.favIcon,
//             color: const Color(0xff67687c),
//           ),
//           20.wGap,
//           const CartIcon(),
//           20.wGap,
//         ],
//       ),
//       body: MultiBlocProvider(
//         providers: [
//           // BlocProvider(create: (BuildContext context) => categoryBloc),
//           // CategoryBloc(categoryApi: CategoryApiImpl())
//           //   ..add(GetCategories())),
//           BlocProvider(create: (BuildContext context) => productsBloc
//               // ProductsBloc(productApi: ProductApiImpl()),
//               ),
//           BlocProvider(create: (BuildContext context) => SortAndFilterBloc()),
//           BlocProvider(
//               create: (BuildContext context) =>
//                   FavouriteBloc(favouriteApi: FavouriteApiImpl())),
//           BlocProvider.value(
//               value: BlocProvider.of<CartBloc>(widget.args.context)),
//         ],
//         child: SafeArea(
//           child: BlocListener<BannerBloc, BannerState>(
//             listener: (context, state) {
//               if (state is SamaGriList) {
//                 isSamaGriLoading = false;
//                 productCategories = state.productCategories;
//
//                 selectedCategory.value = productCategories![0].id ?? 0;
//                 BlocProvider.of<ProductsBloc>(context).add(
//                     GetProductsByCategory(
//                         categoryId: content.first.id ?? 0, isProduct: false));
//               }
//             },
//             child: Column(
//               children: [
//                 10.hGap,
//                 BlocBuilder<BannerBloc, BannerState>(
//                     builder: (context, state) {
//                   if (state is SamaGriList) {
//                     // content = state.data.content;
//                     content = state.productCategories!;
//                     if (content.isNotEmpty) {
//                       selectedCategory.value = content[0].id ?? 0;
//
//                       BlocProvider.of<ProductsBloc>(context).add(
//                           GetProductsByCategory(
//                               categoryId: content.first.id ?? 0,
//                               isProduct: false));
//                     }
//                     int length =  content.length;
//                     return Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 17.w),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: List<Widget>.generate(
//                               length,
//                               (index) => ValueListenableBuilder<int>(
//                                 valueListenable: selectedCategory,
//                                 builder: (buildContext, value, child) {
//                                   return GestureDetector(
//                                     onTap: () {
//                                       selectedCategory.value =
//                                           content[index].id ?? 0;
//
//                                       BlocProvider.of<SortAndFilterBloc>(
//                                               context)
//                                           .add(ClearFilters());
//
//                                       BlocProvider.of<ProductsBloc>(context)
//                                           .add(GetProductsByCategory(
//                                               categoryId:
//                                                   content[index].id ?? 0,
//                                               isProduct:
//                                                   index == 0 ? false : true));
//                                     },
//                                     child: Padding(
//                                       padding:
//                                           const EdgeInsets.only(right: 15),
//                                       child: CategoryWidget(
//                                           imagePath:
//                                               content[index].iconUrl ?? "",
//                                           categoryText:
//                                               content[index].name ?? "",
//                                           isSelected:
//                                               selectedCategory.value ==
//                                                   content[index].id),
//                                     ),
//                                   );
//                                 },
//                               ),
//                             ) +
//                             [
//                               StoreLandingWidget(
//                                 imagePath: AssetsPath.more,
//                                 categoryText: "More",
//                                 onCategorySelected: () {
//                                   context.push(Routes.mainCategoriesScreen,
//                                       extra: MoreCategoriesScreenArgs(
//                                           context: widget.args.context));
//                                 },
//                               )
//                             ],
//                       ),
//                     );
//                   }
//                   return Container();
//                 }),
//                 20.hGap,
//                 BlocBuilder<ProductsBloc, ProductsState>(
//                     builder: (context, state) {
//                   favouriteContext = context;
//
//                   if (state is Products) {
//                     print(".......calling_multipleTimes");
//                     if (state.data.content!.isNotEmpty) {
//                       isProduct =
//                           state.data.content![0].productType == "PRODUCT";
//
//                       List<int> listt = state.data.content!
//                           .where((item) => item.favourite == true)
//                           .map((item) => item.productId)
//                           .toList();
//
//                       print(".......$listt");
//                     }
//                     return Expanded(
//                       child: ProductGridsWidget(
//                         data: state.data,
//                         isScrollable: true,
//                         bloc: productsBloc,
//                         favList: state.data.content!
//                             .where((item) => item.favourite == true)
//                             .map((item) => item.productId)
//                             .toList(),
//                         context: widget.args.context,
//                       ),
//                     );
//                   }
//                   if (state is ProductError) {
//                     return Text(state.errorMessage);
//                   }
//                   return const SizedBox();
//                 }),
//                 BlocBuilder<ProductsBloc, ProductsState>(
//                     builder: (context, state) {
//                   if (state is Products) {
//                     return Container(
//                       margin: const EdgeInsets.only(top: 1),
//                       decoration: BoxDecoration(
//                         borderRadius: const BorderRadius.only(
//                             topLeft: Radius.circular(15.0),
//                             topRight: Radius.circular(15.0)),
//                         color: Colors.white,
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.grey.shade300,
//                             blurRadius: 2.0,
//                             spreadRadius: 0.0,
//                             offset: const Offset(0.0, 0.0),
//                           )
//                         ],
//                       ),
//                       child: BlocProvider(
//                         create: (BuildContext context) => productsBloc,
//                         child: Container(
//                             height: 60.h,
//                             width: double.infinity,
//                             decoration: BoxDecoration(
//                               color: themeData
//                                   .extension<CustomColors>()!
//                                   .blackColor
//                                   .secondColor,
//                             ),
//                             child: Row(
//                               mainAxisAlignment:
//                                   MainAxisAlignment.spaceEvenly,
//                               children: [
//                                 _buildActionButton(
//                                     "Sort", SvgIcons.sortingIcon, () {
//                                   _showCustomBottomSheet(
//                                       context,
//                                       MediaQuery.of(context).size.height / 2,
//                                       ListView.builder(
//                                         itemCount: sortingValue.length,
//                                         itemBuilder: (context, index) =>
//                                             ListTile(
//                                           leading: Container(
//                                             height: 18,
//                                             width: 20,
//                                             decoration: BoxDecoration(
//                                               border: Border.all(
//                                                   color: const Color(
//                                                       0xffcd9738)),
//                                               shape: BoxShape.circle,
//                                             ),
//                                             child: Icon(
//                                               selectedIndex == index
//                                                   ? Icons.circle
//                                                   : null,
//                                               color: const Color(0xffcd9738),
//                                               size: 15,
//                                             ),
//                                           ),
//                                           title: Text(sortingValue[index]),
//                                           onTap: () {
//                                             // setState(() {
//
//                                             productsBloc.add(
//                                                 GetProductsByCategory(
//                                                     categoryId:
//                                                         selectedCategory
//                                                             .value,
//                                                     isProduct: index == 0
//                                                         ? false
//                                                         : true,
//                                                     sortBy:
//                                                         sortingKey[index]));
//
//                                             selectedIndex = index;
//                                             // });
//                                             context.pop();
//                                           },
//                                         ),
//                                       ),
//                                       true);
//                                 }),
//                                 Container(
//                                   height: 30,
//                                   width: 2,
//                                   color: Colors.grey.shade300,
//                                 ),
//                                 _buildActionButton(
//                                     "Filter", SvgIcons.filterIcon, () {
//                                   showModalBottomSheet(
//                                       isDismissible: false,
//                                       isScrollControlled: true,
//                                       showDragHandle: false,
//                                       useSafeArea: true,
//                                       enableDrag: false,
//                                       context: context,
//                                       elevation: 0,
//                                       builder: (BuildContext context) {
//                                         return StoreFilterScreen(
//                                           bloc: productsBloc,
//                                           categoryId: selectedCategory.value,
//                                           isProduct: isProduct,
//                                           isCategory: true,
//                                         );
//                                       });
//                                   // context.push(Routes.productFilterScreen);
//                                 }),
//                               ],
//                             )
//
//                             // StoreSortFilterWidget(),
//                             ),
//                       ),
//                     );
//                   }
//                   return const SizedBox();
//                 })
//               ],
//             ),
//           ),
//         ),
//       ),
//     ),
//   );
// }

Widget _buildActionButton(String label, String icon, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.0),
        splashColor: Colors.blueAccent.withOpacity(0.2),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          child: Row(
            children: [
              CustomSvgIcons(
                icon: icon,
                height: 17,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xffAE6F29),
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

void _showCustomBottomSheet(
    BuildContext context, double height, Widget widget, bool isSorting) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    isDismissible: isSorting ? true : false,
    barrierColor: isSorting ? null : Colors.white,
    useSafeArea: isSorting ? false : true,
    enableDrag: isSorting ? true : false,
    builder: (BuildContext context) {
      return SizedBox(
          height: height,
          child: Column(
            children: [
              if (isSorting)
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Container(
                        height: 6.0,
                        width: 60.0,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 15, top: 25, bottom: 7),
                          child: Text(
                            "Sort by",
                            style: Theme.of(context)
                                .extension<TextStyleThemeExtension>()
                                ?.bold18!
                                .copyWith(color: Colors.black, fontSize: 18),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              Expanded(child: widget),
            ],
          ));
    },
  );
}
