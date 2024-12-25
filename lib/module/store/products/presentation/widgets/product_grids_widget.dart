import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/favourite/presentation/bloc/favourite_bloc.dart';
import 'package:daiv/module/store/product_details/presentation/screens/arguments/product_details_screen_args.dart';
import 'package:daiv/module/store/products/data/model/products_model.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductGridsWidget extends StatelessWidget {
  const ProductGridsWidget(
      {super.key, required this.data, this.isScrollable = false});
  final ProductListModel data;
  final bool isScrollable;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return GridView.builder(
        physics: (isScrollable) ? null : const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.75,
        ),
        itemCount: data.response.length,
        itemBuilder: (_, index) {
          ProductOverview product = data.response[index];

          final ValueNotifier<bool> favourite =
              ValueNotifier(product.favourite);

          bool showOff = product.sellingPrice == product.mrp;

          String off =
              (((product.mrp - product.sellingPrice) * 100) / product.mrp)
                  .toStringAsFixed(2);

          return GestureDetector(
              onTap: () => context.push(Routes.productDetailsScreen,
                  extra: ProductDetailsScreenArgs(
                      productId: product.productId, context: context)),
              child: Column(
                children: [
                  Container(
                    height: 157.h,
                    width: 163.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 15.w, vertical: 13.h),
                          child: Image.network(
                            product.imageUrl,
                            errorBuilder: (ctx, _, __) {
                              return const SizedBox();
                            },
                            loadingBuilder: (ctx, child, loadingProgress) {
                              if (loadingProgress == null) {
                                return child;
                              }
                              return const SizedBox();
                            },
                          ),
                        ),
                        Positioned(
                          left: 8.w,
                          bottom: 8.h,
                          child: Visibility(
                            visible: product.rating != '0',
                            child: Container(
                              width: 45.w,
                              height: 20.h,
                              decoration: BoxDecoration(
                                color: themeData.cardColor.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    SvgIcons.starIcon,
                                    height: 13.h,
                                    width: 13.w,
                                  ),
                                  4.wGap,
                                  TextWidget(
                                    textContent: product.rating.toString(),
                                    tStyle: themeData
                                        .extension<TextStyleThemeExtension>()!
                                        .medium11!
                                        .copyWith(
                                          fontFamily:
                                              GoogleFonts.inter().fontFamily,
                                        ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                        if (!product.inStock)
                          Container(
                            height: 157.h,
                            width: 163.w,
                            decoration: BoxDecoration(
                              color: themeData.cardColor.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: themeData.colorScheme.onPrimary,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: TextWidget(
                                    textContent: "Out of Stock",
                                    tStyle: themeData
                                        .extension<TextStyleThemeExtension>()!
                                        .medium11Red!,
                                  )),
                            ),
                          ),
                      ],
                    ),
                  ),
                  8.hGap,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 126.w,
                              child: TextWidget(
                                textContent: product.productName,
                                tStyle: themeData
                                    .extension<TextStyleThemeExtension>()!
                                    .regular14!,
                                maxLines: 2,
                                overFlow: TextOverflow.ellipsis,
                                tAlign: TextAlign.start,
                              ),
                            ),
                            1.hGap,
                            Row(
                              children: [
                                TextWidget(
                                  textContent: '₹ ${product.sellingPrice}',
                                  tStyle: themeData
                                      .extension<TextStyleThemeExtension>()!
                                      .semiBold14!,
                                ),
                                4.wGap,
                                if (showOff)
                                  TextWidget(
                                    textContent: '₹ ${product.mrp}',
                                    tStyle: themeData
                                        .extension<TextStyleThemeExtension>()!
                                        .regular12Grey!
                                        .copyWith(
                                            fontFamily:
                                                GoogleFonts.inter().fontFamily,
                                            decoration:
                                                TextDecoration.lineThrough,
                                            decorationColor: themeData
                                                .extension<CustomColors>()!
                                                .grayColors
                                                .secondColor),
                                  ),
                              ],
                            ),
                            1.hGap,
                            if (showOff)
                              TextWidget(
                                textContent: '$off% OFF',
                                tStyle: themeData
                                    .extension<TextStyleThemeExtension>()!
                                    .medium16PrimaryColor!
                                    .copyWith(fontSize: 11),
                              ),
                          ],
                        ),
                        BlocListener<FavouriteBloc, FavouriteState>(
                          listener: (context, state) {
                            if (state is FavouriteAdded) {
                              if (product.productId == state.productId) {
                                favourite.value = true;
                              }
                            }
                            if (state is FavouriteDeleted) {
                              if (product.productId == state.productId) {
                                favourite.value = false;
                              }
                            }
                          },
                          child: ValueListenableBuilder(
                              valueListenable: favourite,
                              builder: (context, value, _) {
                                return CustomSvgIcons(
                                  onTap: () {
                                    if (value) {
                                      BlocProvider.of<FavouriteBloc>(context)
                                          .add(DeleteFavourite(
                                        productId: product.productId,
                                        getFavourite: false,
                                      ));
                                    } else {
                                      BlocProvider.of<FavouriteBloc>(context)
                                          .add(AddFavourite(
                                        productId: product.productId,
                                      ));
                                    }
                                  },
                                  icon: value
                                      ? SvgIcons.favFilledIcon
                                      : SvgIcons.favIcon,
                                  color: themeData
                                      .extension<CustomColors>()!
                                      .greenColors
                                      .secondColor,
                                );
                              }),
                        ),
                      ],
                    ),
                  ),
                ],
              ));
        });
  }
}
