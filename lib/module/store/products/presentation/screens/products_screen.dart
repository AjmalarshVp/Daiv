import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/widgets/cart_icon.dart';
import 'package:daiv/module/store/favourite/domain/repositories/favourite_api_impl.dart';
import 'package:daiv/module/store/favourite/presentation/bloc/favourite_bloc.dart';
import 'package:daiv/module/store/favourite/presentation/screens/arguments/favourite_screen_args.dart';
import 'package:daiv/module/store/products/domain/repositories/product_api_impl.dart';
import 'package:daiv/module/store/products/presentation/bloc/products/products_bloc.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/products_screen_args.dart';
import 'package:daiv/module/store/products/presentation/widgets/product_grids_widget.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/bloc/sort_and_filter/sort_and_filter_bloc.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/screens/arguments/sort_filter_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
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

  @override
  void initState() {
    super.initState();

    productsBloc.add(
        GetProductsBySubCategory(subCategoryId: widget.args.subCategoryId));
  }

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return BlocProvider(
      create: (BuildContext context) =>
          CartBloc(cartApi: CartApiImpl())..add(GetCart()),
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
            BlocProvider(create: (BuildContext context) => SortAndFilterBloc()),
            BlocProvider(
                create: (BuildContext context) =>
                    FavouriteBloc(favouriteApi: FavouriteApiImpl())),
          ],
          child: Column(
            children: [
              16.hGap,
              BlocBuilder<ProductsBloc, ProductsState>(
                  builder: (context, state) {
                favouriteContext = context;

                if (state is Products) {
                  return Expanded(
                    child: ProductGridsWidget(
                      data: state.data,
                      isScrollable: true,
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
                    height: 84.h,
                    color: themeData
                        .extension<CustomColors>()!
                        .blackColor
                        .secondColor,
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
                    child: GestureDetector(
                      onTap: () {
                        context.push(Routes.productSortFilterScreen,
                            extra: SortFilterScreenArgs(
                                subCategoryId: selectedSubCategory.value,
                                context: context));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: themeData
                              .extension<CustomColors>()!
                              .blackColor
                              .thirdColor,
                          borderRadius: const BorderRadius.all(
                            Radius.circular(16),
                          ),
                          border: Border.all(color: themeData.disabledColor),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomSvgIcons(icon: SvgIcons.filterIcon),
                            2.wGap,
                            TextWidget(
                                textContent: "Sort and Filter",
                                tStyle: themeData
                                    .extension<TextStyleThemeExtension>()!
                                    .medium18!),
                            BlocBuilder<SortAndFilterBloc, SortAndFilterState>(
                                builder: (context, state) {
                              if (state is Filters && state.count > 0) {
                                return TextWidget(
                                    textContent: ' (${state.count})',
                                    tStyle: themeData
                                        .extension<TextStyleThemeExtension>()!
                                        .medium18!);
                              }
                              return const SizedBox();
                            }),
                          ],
                        ),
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
    );
  }
}
