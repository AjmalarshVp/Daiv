import 'package:daiv/module/store/favourite/data/model/favourite_model.dart';
import 'package:daiv/module/store/product_details/presentation/screens/arguments/product_details_screen_args.dart';
import 'package:daiv/utils/common_widgets/common_border.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../bloc/favourite_bloc.dart';

class FavouriteGridsWidget extends StatelessWidget {
  const FavouriteGridsWidget(
      {super.key, required this.data, this.isScrollable = false});
  final FavouriteModel data;
  final bool isScrollable;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: GridView.builder(
          physics: (isScrollable) ? null : const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.09,
          ),
          itemCount: data.products.length,
          itemBuilder: (_, index) {
            FavProductOverview product = data.products[index];

            bool showOff = product.sellingPrice < product.mrp;

            String off =
                (((product.mrp - product.sellingPrice) * 100) / product.mrp)
                    .ceil()
                    .toString();

            return Column(
              children: [
                Stack(
                  children: [
                    GradientBorderContainer(
                      child: Container(
                        height: 245.h,
                        width: 162.w,
                        // padding: const EdgeInsets.all(12.0),
                        child: GestureDetector(
                          onTap: () => context.push(Routes.productDetailsScreen,
                              extra: ProductDetailsScreenArgs(
                                  productId: product.productId,
                                  context: context, productType: "PRODUCT")),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                height: 130.h,
                                width: 138.w,
                                child: Image.network(
                                  product.image1,
                                  errorBuilder: (context, _, __) {
                                    return const SizedBox();
                                  },
                                  loadingBuilder: (context, child, __) {
                                    return SizedBox(
                                      child: child,
                                    );
                                  },
                                ),
                              ),
                              12.hGap,
                              Text(
                                product.productName,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    SvgIcons.starIcon,
                                    height: 16,
                                    width: 16,
                                    fit: BoxFit.cover,
                                  ),
                                  Text(
                                    "  ${product.rating} ",
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xffACAEC3),
                                    ),
                                  ),
                                  Text(
                                    "(${product.ratingCount}) Ratings",
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xffACAEC3),
                                    ),
                                  ),
                                ],
                              ),
                              4.hGap,
                              Row(
                                children: [
                                  Text(
                                    "₹${product.sellingPrice}",
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black,
                                    ),
                                  ),
                                  if (showOff) ...[
                                    4.wGap,
                                    Text(
                                      "₹${product.mrp}",
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xff8D8E9F),
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    ),
                                    2.5.wGap,
                                    Text(
                                      "$off% OFF",
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFCD9738),
                                      ),
                                    ),
                                  ]
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 20,
                      right: 10,
                      child: SvgPicture.asset(
                        product.favourite ?
                        SvgIcons.favFilledIcon
                       : SvgIcons.favIcon,
                        height: 20,
                        width: 20,
                      ),
                    ),
                  ],
                ),
                20.hGap,
                CommonElevatedButton(
                  label: 'Add to Bag',
                  width: double.infinity,
                  height: 40.h,
                  onPressed: () {
                    // Add your cart functionality here
                  },
                ),
              ],
            );
          }),
    );
  }
}
