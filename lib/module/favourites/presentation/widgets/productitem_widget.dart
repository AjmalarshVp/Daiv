import 'package:daiv/module/favourites/presentation/widgets/gradientborder_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../data/product_model.dart';

class ProductItemWidget extends StatefulWidget {
  final List<ProductItem> productItems;

  const ProductItemWidget({
    Key? key,
    required this.productItems,
  }) : super(key: key);

  @override
  State<ProductItemWidget> createState() => _ProductItemWidgetState();
}

class _ProductItemWidgetState extends State<ProductItemWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Products',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Manrope',
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.push(Routes.productShowmore);
                },
                child: Container(
                  padding: const EdgeInsets.all(4.0),
                  child: const Text(
                    "Show More",
                    style: TextStyle(
                      color: Color(0xFF8C5E26),
                      fontFamily: 'Manrope',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFF8C5E26),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: widget.productItems.map((product) {
              return Padding(
                padding: const EdgeInsets.only(right: 10.0),
                child:
                Column(
                  children: [
                    CustomPaint(
                      painter: GradientBorderPainter(),
                      child:
                      Container(
                        height: 241,
                        width: 170,
                        child: Padding(
                          // padding: const EdgeInsets.all(14.0),
                          padding: const EdgeInsets.symmetric(horizontal: 14.0,vertical: 14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                children: [
                                  Center(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child: SizedBox(
                                        width: 108,
                                        height: 102,
                                        child: Image.asset(
                                          product.imageUrl,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 2,
                                    right: 2,
                                    child: CustomSvgIcons(
                                      icon: SvgIcons.favoriteheart,
                                     height: 20,
                                      width: 20,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              SizedBox(
                                width: 143,
                                child: Text(
                                  product.productName,
                                  textAlign: TextAlign.left,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                  style: const TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [

                                  const Icon(
                                    Icons.star,
                                    color: Color(0xffFFAD0D),
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${product.rating} (${product.numberOfRatings})Ratings',
                                    style: const TextStyle(
                                      fontFamily: 'Manrope',
                                      fontSize: 12,
                                      color: Color(0xff8D8E9F),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),

                               Row(
                                  children: [
                                    Text(
                                      '₹${product.price}',
                                      style: const TextStyle(
                                        fontFamily: 'Cabinet Grotesk',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '₹${product.scratchedPrice}',
                                      style: const TextStyle(
                                        fontFamily: 'Cabinet Grotesk',
                                        fontSize: 11,
                                        color: Color(0xff8D8E9F),
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${product.discount}OFF',
                                      style: const TextStyle(
                                        fontFamily: 'Manrope',
                                        fontSize: 12,
                                        color: Color(0xffCD9738),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ),

                    ),

                    const SizedBox(height: 4),
                    GradientButton(buttonText: 'Add to Bag', onPressed: () {  },)
                  ],
                ),

              );
            }).toList(),

          ),
        ),

      ],
    );
  }
}


class GradientButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback? onPressed;

  const GradientButton({Key? key,
    required this.buttonText,
    required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 29,
        width: 162,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFF7AE45),
              Color(0xFF8C5E26),

            ], // Gradient colors
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            buttonText,
            style: const TextStyle(
              fontSize: 14,
              fontFamily: 'Cabinet Grotesk',
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
