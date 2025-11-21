import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/widgets/cart_icon.dart';
import 'package:daiv/module/store/favourite/domain/repositories/favourite_api_impl.dart';
import 'package:daiv/module/store/favourite/presentation/bloc/favourite_bloc.dart';
import 'package:daiv/module/store/favourite/presentation/screens/arguments/favourite_screen_args.dart';
import 'package:daiv/module/store/products/data/model/products_model.dart';
import 'package:daiv/module/store/products/domain/repositories/product_api_impl.dart';
import 'package:daiv/module/store/products/presentation/bloc/products/products_bloc.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/products_screen_args.dart';
import 'package:daiv/module/store/products/presentation/widgets/product_grids_widget.dart';
import 'package:daiv/module/store/sort_and_filter/domain/repositories/sort_and_filter_api_impl.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/bloc/sort_and_filter/sort_and_filter_bloc.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/screens/store_filter_screen.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/widgets/store_sort_filter_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart'
    show CustomSnackBar;
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key, required this.args});

  final ProductsScreenArgs args;

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen>
    with SingleTickerProviderStateMixin {
  final ProductsBloc productsBloc = ProductsBloc(productApi: ProductApiImpl());
  int productsLength = 25;
  BuildContext? favouriteContext;

  ValueNotifier<int> selectedSubCategory = ValueNotifier(-1);
  ProductListModel data = ProductListModel();
  bool isLoading = true;
  int selectedIndex = -1;

  @override
  void initState() {
    super.initState();

    productsBloc.add(GetProductsBySubCategory(
        subCategoryId: widget.args.subCategoryId,
        categoryId: widget.args.category));
  }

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

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return BlocProvider.value(
      value: BlocProvider.of<CartBloc>(widget.args.context!),
      child: CustomScaffold(
        appBar: CustomAppBar(
          title: widget.args.name,
          action: [
            CustomSvgIcons(
              onTap: () {},
              icon: SvgIcons.searchIcon,
            ),
            20.wGap,
            CustomSvgIcons(
              onTap: () {
                context.push(Routes.eCommFavouriteScreen,
                    extra: FavouriteScreenArgs(
                        context: favouriteContext, bloc: productsBloc));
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
            BlocProvider(
              create: (BuildContext context) => productsBloc,
            ),
            BlocProvider(create: (BuildContext context) => SortAndFilterBloc(sortAndFilterApi: SortAndFilterApiImpl())),
            BlocProvider(
                create: (BuildContext context) =>
                    FavouriteBloc(favouriteApi: FavouriteApiImpl())),
            BlocProvider.value(
                value: BlocProvider.of<CartBloc>(widget.args.context)),
          ],
          child: BlocListener<ProductsBloc, ProductsState>(
            listener: (context, state) {
              if (state is Products) {
                isLoading = false;
                data = state.data;
              }
              if (state is ProductError) {
                isLoading = false;
                CustomSnackBar(
                  context: context,
                  message: state.errorMessage,
                ).showError();
              }
            },
            child: Column(
              children: [
                20.hGap,
                BlocBuilder<ProductsBloc, ProductsState>(
                    builder: (context, state) {
                  favouriteContext = context;

                  // if (state is Products) {

                  return isLoading
                      ? const Expanded(
                          child: Center(child: CircularProgressIndicator()))
                      : data.content == null
                          ? const Expanded(
                              child: Center(child: Text("No Data")))
                          : data.content!.isEmpty
                              ? const Expanded(
                                  child: Center(child: Text("No Products")))
                              : Expanded(
                                  child: ProductGridsWidget(
                                    data: data,
                                    isScrollable: true,
                                    bloc: productsBloc,
                                    favList: data.content!
                                        .where((item) => item.favourite == true)
                                        .map((item) => item.productId)
                                        .toList(),
                                    context: widget.args.context,
                                    onFavUpdated: () {
                                      productsBloc.add(GetProductsBySubCategory(
                                          subCategoryId:
                                              widget.args.subCategoryId,
                                          categoryId: widget.args.category));
                                    },
                                  ),
                                );

                  // }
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
                            height: 80.h,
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
                                                GetProductsBySubCategory(
                                                    subCategoryId: widget
                                                        .args.subCategoryId,
                                                    categoryId:
                                                        widget.args.category,
                                                    sortBy: sortingKey[index]));
                                            // productsBloc.add(
                                            //     GetProductsByCategory(
                                            //         categoryId:
                                            //         selectedCategory.value,
                                            //         isProduct: index == 0
                                            //             ? false
                                            //             : true,
                                            //         sortBy: sortingKey[index]));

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
                                          categoryId: widget.args.category,
                                          isProduct: true,
                                          isCategory: false,
                                          subcategoryId:
                                              widget.args.subCategoryId,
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
              CustomSvgIcons(icon: icon),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xffAE6F29),
                  fontSize: 18,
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
