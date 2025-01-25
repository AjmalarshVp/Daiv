import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/product_details/presentation/screens/arguments/product_details_screen_args.dart';
import 'package:daiv/module/store/products/domain/repositories/product_api_impl.dart';
import 'package:daiv/module/store/products/presentation/bloc/products/products_bloc.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/product_and_category_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../store/landing_page/presentation/widget/store_landing_widget.dart';
import '../../../store/products/data/model/products_model.dart';

class HomeProductView extends StatefulWidget {
  const HomeProductView({super.key});

  @override
  State<HomeProductView> createState() => _HomeProductViewState();
}

class _HomeProductViewState extends State<HomeProductView> {
  late ProductsBloc _blocProduct;
  @override
  void initState() {
    _blocProduct = ProductsBloc(productApi: ProductApiImpl())
      ..add(GetProductsByCategory(categoryId: 2));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider(
      create: (context) => _blocProduct,
      child: BlocBuilder<ProductsBloc, ProductsState>(
        builder: (context, state) {
          if (state is Products) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    child: Row(
                      children: [
                        SizedBox(
                            width: 25,
                            child: Image.asset(
                              "assets/png/Group 3.png",
                              fit: BoxFit.contain,
                            )),
                        10.wGap,
                        Text(
                          "Samagri Combos & Kits",
                          style: theme
                              .extension<TextStyleThemeExtension>()
                              ?.medium18!
                              .copyWith(color: Colors.black),
                        ),
                        const Spacer(),
                        // BlocProvider(
                        //   create: (BuildContext context) =>
                        //       CartBloc(cartApi: CartApiImpl())..add(GetCart()),
                        //   child: BlocBuilder<CartBloc, CartState>(
                        //     builder: (context, state) {
                        //       return GestureDetector(
                        //         onTap: () => context.push(
                        //             Routes.productsAndCategoryScreen,
                        //             extra: ProductsCategoryScreenArgs(
                        //               context: context,
                        //             )),
                        //         child: Text(
                        //           "See More",
                        //           style: theme
                        //               .extension<TextStyleThemeExtension>()
                        //               ?.medium13!
                        //               .copyWith(
                        //                   color: const Color(0xff8C5E26),
                        //                   decoration: TextDecoration.underline,
                        //                   decorationColor:
                        //                       const Color(0xff8C5E26)),
                        //         ),
                        //       );
                        //     },
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 300,
                  // child: StoreCardDiolog(),
                  // child: ListView.builder(
                  //   scrollDirection: Axis.horizontal,
                  //   itemCount: state.data.response.length,
                  //   itemBuilder: (context, index) => GestureDetector(
                  //     onTap: () => context.push(Routes.productDetailsScreen,
                  //         extra: ProductDetailsScreenArgs(
                  //           productId: state.data.response[index].productId,
                  //           context: context,
                  //         )),
                  //     child: Padding(
                  //         padding: EdgeInsets.all(6.0),
                  //         child: ProductCard(
                  //           data: state.data.response[index],
                  //         )),
                  //   ),
                  // ),
                  child: StoreCardDiolog(),
                ),
              ],
            );
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}

class ProductCard extends StatefulWidget {
  const ProductCard({super.key, required this.data});
  final ProductOverview data;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 2.2,
      decoration: const BoxDecoration(color: Colors.white60),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(0.0),
                  child: Container(
                    height: 170,
                    width: MediaQuery.of(context).size.width / 2.2,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10)),
                        image: DecorationImage(
                            image: NetworkImage(widget.data.imageUrl),
                            fit: BoxFit.contain)),
                  ),
                ),
                Positioned(
                  top: 15,
                  right: 15,
                  child: CustomSvgIcons(
                    icon: widget.data.favourite
                        ? SvgIcons.favFilledIcon
                        : SvgIcons.favIcon,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              widget.data.productName,
              style: Theme.of(context)
                  .extension<TextStyleThemeExtension>()
                  ?.bold14!,
            ),
            5.hGap,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CustomSvgIcons(
                  icon: SvgIcons.starIcon,
                  height: 15,
                ),
                3.wGap,
                Text(
                  widget.data.ratingCount.toString(),
                  style: Theme.of(context)
                      .extension<TextStyleThemeExtension>()
                      ?.greyRegular10!
                      .copyWith(fontSize: 14),
                ),
                3.wGap,
                Text(
                  "(${widget.data.ratingCount}) Ratings",
                  style: Theme.of(context)
                      .extension<TextStyleThemeExtension>()
                      ?.greyRegular10!
                      .copyWith(fontSize: 14),
                ),
              ],
            ),
            5.hGap,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "₹${widget.data.sellingPrice} ",
                  style: Theme.of(context)
                      .extension<TextStyleThemeExtension>()
                      ?.bold16!,
                ),
                Text("₹${widget.data.mrp}",
                    style: Theme.of(context)
                        .extension<TextStyleThemeExtension>()
                        ?.medium10!
                        .copyWith(
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey)),
                Text(
                  "50% OFF",
                  style: Theme.of(context)
                      .extension<TextStyleThemeExtension>()
                      ?.bold10!
                      .copyWith(color: const Color(0xffCD9738)),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
