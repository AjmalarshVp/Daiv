import 'package:daiv/config/ui_themes/style/custom_colors.dart';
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
import 'package:daiv/module/store/sort_and_filter/presentation/bloc/sort_and_filter/sort_and_filter_bloc.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/widgets/store_sort_filter_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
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

  @override
  void initState() {
    super.initState();

    productsBloc.add(GetProductsBySubCategory(
        subCategoryId: widget.args.subCategoryId,
        categoryId: widget.args.category));
  }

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
            BlocProvider.value(
                value: BlocProvider.of<CartBloc>(widget.args.context)),
          ],
          child: BlocListener<ProductsBloc, ProductsState>(
            listener: (context, state) {
              if (state is Products) {
                isLoading = false;
                data = state.data;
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
                      : Expanded(
                          child: ProductGridsWidget(
                            data: data,
                            isScrollable: true,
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
                      child: Container(
                        height: 84.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: themeData
                              .extension<CustomColors>()!
                              .blackColor
                              .secondColor,
                        ),
                        child: const StoreSortFilterWidget(),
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
