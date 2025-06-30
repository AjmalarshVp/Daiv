import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/widgets/cart_icon.dart';
import 'package:daiv/module/store/categories/data/model/categories_model.dart';
import 'package:daiv/module/store/categories/domain/repositories/category_api_impl.dart';
import 'package:daiv/module/store/categories/presentation/bloc/category/category_bloc.dart';
import 'package:daiv/module/store/categories/presentation/screens/arguments/more_categories_screen.dart';
import 'package:daiv/module/store/favourite/domain/repositories/favourite_api_impl.dart';
import 'package:daiv/module/store/favourite/presentation/bloc/favourite_bloc.dart';
import 'package:daiv/module/store/favourite/presentation/screens/arguments/favourite_screen_args.dart';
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
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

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
  List<Category> content = [];
  bool isProduct = false;
  int categoryId = 0;

  ValueNotifier<int> selectedCategory = ValueNotifier(-1);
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
  bool hasLoadedCategories = false;

  @override
  void initState() {
    print("......calling inint");
    productsBloc = ProductsBloc(productApi: ProductApiImpl());

    // categoryBloc = CategoryBloc(categoryApi: CategoryApiImpl())
    //   ..add(GetCategories());

    categoryBloc = CategoryBloc(categoryApi: CategoryApiImpl());

    if (!hasLoadedCategories) {
      categoryBloc.add(GetCategories());
      hasLoadedCategories = true;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: BlocProvider.of<CartBloc>(widget.args.context)..add(GetCart()),
        ),
        // BlocProvider(
        //   create: (context) => SubjectBloc(),
        // ),

        BlocProvider(create: (BuildContext context) => categoryBloc),
      ],
      child: CustomScaffold(
        appBar: CustomAppBar(
          title: "Samagri",
          action: [
            CustomSvgIcons(
              onTap: () {},
              icon: SvgIcons.searchIcon,
            ),
            20.wGap,
            CustomSvgIcons(
              onTap: () {
                context.push(Routes.eCommFavouriteScreen,
                    extra: FavouriteScreenArgs(context: favouriteContext));
              },
              icon: SvgIcons.favIcon,
              color: const Color(0xff67687c),
            ),
            20.wGap,
            const CartIcon(),
            20.wGap,
          ],
        ),
        body: MultiBlocProvider(
          providers: [
            // BlocProvider(create: (BuildContext context) => categoryBloc),
            // CategoryBloc(categoryApi: CategoryApiImpl())
            //   ..add(GetCategories())),
            BlocProvider(create: (BuildContext context) => productsBloc
                // ProductsBloc(productApi: ProductApiImpl()),
                ),
            BlocProvider(create: (BuildContext context) => SortAndFilterBloc()),
            BlocProvider(
                create: (BuildContext context) =>
                    FavouriteBloc(favouriteApi: FavouriteApiImpl())),
            BlocProvider.value(
                value: BlocProvider.of<CartBloc>(widget.args.context)),
          ],
          child: SafeArea(
            child: Column(
              children: [
                10.hGap,
                BlocBuilder<CategoryBloc, CategoryState>(
                    builder: (context, state) {
                  if (state is Categories) {
                    content = state.data.content;

                    if (content.isNotEmpty) {
                      selectedCategory.value = content[0].categoryId;

                      BlocProvider.of<ProductsBloc>(context).add(
                          GetProductsByCategory(
                              categoryId: content.first.categoryId,
                              isProduct: false));
                    }
                    int length = content.length > 2 ? 2 : content.length;
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 17.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List<Widget>.generate(
                              length,
                              (index) => ValueListenableBuilder<int>(
                                valueListenable: selectedCategory,
                                builder: (buildContext, value, child) {
                                  return GestureDetector(
                                    onTap: () {
                                      selectedCategory.value =
                                          content[index].categoryId;

                                      BlocProvider.of<SortAndFilterBloc>(
                                              context)
                                          .add(ClearFilters());

                                      BlocProvider.of<ProductsBloc>(context)
                                          .add(GetProductsByCategory(
                                              categoryId:
                                                  content[index].categoryId,
                                              isProduct:
                                                  index == 0 ? false : true));
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.only(right: 15),
                                      child: CategoryWidget(
                                          imagePath: content[index].icon,
                                          categoryText:
                                              content[index].categoryName,
                                          isSelected: selectedCategory.value ==
                                              content[index].categoryId),
                                    ),
                                  );
                                },
                              ),
                            ) +
                            [
                              StoreLandingWidget(
                                imagePath: AssetsPath.more,
                                categoryText: "More",
                                onCategorySelected: () {
                                  context.push(Routes.mainCategoriesScreen,
                                      extra: MoreCategoriesScreenArgs(
                                          context: widget.args.context));
                                },
                              )
                            ],
                      ),
                    );
                  }
                  return Container();
                }),
                20.hGap,
                BlocBuilder<ProductsBloc, ProductsState>(
                    builder: (context, state) {
                  favouriteContext = context;

                  if (state is Products) {
                    print(".......calling_multipleTimes");
                    if (state.data.content!.isNotEmpty) {
                      isProduct =
                          state.data.content![0].productType == "PRODUCT";

                      List<int> listt = state.data.content!
                          .where((item) => item.favourite == true)
                          .map((item) => item.productId)
                          .toList();

                      print(".......$listt");
                    }
                    return Expanded(
                      child: ProductGridsWidget(
                        data: state.data,
                        isScrollable: true,
                        bloc: productsBloc,
                        favList: state.data.content!
                            .where((item) => item.favourite == true)
                            .map((item) => item.productId)
                            .toList(),
                        context: widget.args.context,
                      ),
                    );
                  }
                  if (state is ProductError) {
                    return Text(state.errorMessage);
                  }
                  return const SizedBox();
                }),
                BlocBuilder<ProductsBloc, ProductsState>(
                    builder: (context, state) {
                  if (state is Products) {
                    return Container(
                      margin: const EdgeInsets.only(top: 1),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(15.0),
                            topRight: Radius.circular(15.0)),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade300,
                            blurRadius: 2.0,
                            spreadRadius: 0.0,
                            offset: const Offset(0.0, 0.0),
                          )
                        ],
                      ),
                      child: BlocProvider(
                        create: (BuildContext context) => productsBloc,
                        child: Container(
                            height: 60.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: themeData
                                  .extension<CustomColors>()!
                                  .blackColor
                                  .secondColor,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _buildActionButton("Sort", SvgIcons.sortingIcon,
                                    () {
                                  _showCustomBottomSheet(
                                      context,
                                      MediaQuery.of(context).size.height / 2,
                                      ListView.builder(
                                        itemCount: sortingValue.length,
                                        itemBuilder: (context, index) =>
                                            ListTile(
                                          leading: Container(
                                            height: 18,
                                            width: 20,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color:
                                                      const Color(0xffcd9738)),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              selectedIndex == index
                                                  ? Icons.circle
                                                  : null,
                                              color: const Color(0xffcd9738),
                                              size: 15,
                                            ),
                                          ),
                                          title: Text(sortingValue[index]),
                                          onTap: () {
                                            // setState(() {

                                            productsBloc.add(
                                                GetProductsByCategory(
                                                    categoryId:
                                                        selectedCategory.value,
                                                    isProduct: index == 0
                                                        ? false
                                                        : true,
                                                    sortBy: sortingKey[index]));

                                            selectedIndex = index;
                                            // });
                                            context.pop();
                                          },
                                        ),
                                      ),
                                      true);
                                }),
                                Container(
                                  height: 30,
                                  width: 2,
                                  color: Colors.grey.shade300,
                                ),
                                _buildActionButton(
                                    "Filter", SvgIcons.filterIcon, () {
                                  showModalBottomSheet(
                                      isDismissible: false,
                                      isScrollControlled: true,
                                      showDragHandle: false,
                                      useSafeArea: true,
                                      enableDrag: false,
                                      context: context,
                                      elevation: 0,
                                      builder: (BuildContext context) {
                                        return StoreFilterScreen(
                                          bloc: productsBloc,
                                          categoryId: selectedCategory.value,
                                          isProduct: isProduct,
                                          isCategory: true,
                                        );
                                      });
                                  // context.push(Routes.productFilterScreen);
                                }),
                              ],
                            )

                            // StoreSortFilterWidget(),
                            ),
                      ),
                    );
                  }
                  return const SizedBox();
                })
              ],
            ),
          ),
        ),
      ),
    );
  }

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
                    fontSize: 16,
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
}
