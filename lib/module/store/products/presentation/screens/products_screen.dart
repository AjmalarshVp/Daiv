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
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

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
              20.hGap,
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
                    child: Container(
                      height: 84.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: themeData
                            .extension<CustomColors>()!
                            .blackColor
                            .secondColor,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          GestureDetector(
                            onTap: () {},
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomSvgIcons(icon: SvgIcons.sortingIcon),
                                5.wGap,
                                TextWidget(
                                    textContent: "Sort",
                                    tStyle: TextStyle(
                                        fontFamily:
                                            GoogleFonts.manrope().fontFamily,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xffAE6F29))),
                                BlocBuilder<SortAndFilterBloc,
                                        SortAndFilterState>(
                                    builder: (context, state) {
                                  if (state is Filters && state.count > 0) {
                                    return TextWidget(
                                        textContent: ' (${state.count})',
                                        tStyle: themeData
                                            .extension<
                                                TextStyleThemeExtension>()!
                                            .medium18!);
                                  }
                                  return const SizedBox();
                                }),
                              ],
                            ),
                          ),
                          Container(
                            height: 36,
                            width: 1,
                            color: const Color(0xffE6E6E6),
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomSvgIcons(icon: SvgIcons.filterIcon),
                                5.wGap,
                                TextWidget(
                                    textContent: "Filter",
                                    tStyle: TextStyle(
                                        fontFamily:
                                            GoogleFonts.manrope().fontFamily,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xffAE6F29))),
                                BlocBuilder<SortAndFilterBloc,
                                        SortAndFilterState>(
                                    builder: (context, state) {
                                  if (state is Filters && state.count > 0) {
                                    return TextWidget(
                                        textContent: ' (${state.count})',
                                        tStyle: themeData
                                            .extension<
                                                TextStyleThemeExtension>()!
                                            .medium18!);
                                  }
                                  return const SizedBox();
                                }),
                              ],
                            ),
                          ),
                        ],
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
