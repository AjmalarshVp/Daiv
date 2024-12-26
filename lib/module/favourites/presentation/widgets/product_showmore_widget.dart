import 'package:daiv/module/favourites/presentation/widgets/gradientborder_widget.dart';
import 'package:daiv/module/favourites/presentation/widgets/productitem_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../data/product_model.dart';

class ProductShowmoreWidget extends StatefulWidget {
  final ProductItem productItem;

  const ProductShowmoreWidget({
    Key? key,
    required this.productItem,
  }) : super(key: key);

  @override
  State<ProductShowmoreWidget> createState() => _ProductShowmoreWidgetState();
}

class _ProductShowmoreWidgetState extends State<ProductShowmoreWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 10.0),
                child: Column(
                  children: [
                    CustomPaint(
                      painter: GradientBorderPainter(),
                      child: Container(
                        height: 241,
                        width: 180,
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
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
                                          widget.productItem.imageUrl,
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
                                  widget.productItem.productName,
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
                                    '${widget.productItem.rating} (${widget.productItem.numberOfRatings}) Ratings',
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
                                    '₹${widget.productItem.price}',
                                    style: const TextStyle(
                                      fontFamily: 'Cabinet Grotesk',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '₹${widget.productItem.scratchedPrice}',
                                    style: const TextStyle(
                                      fontFamily: 'Cabinet Grotesk',
                                      fontSize: 11,
                                      color: Color(0xff8D8E9F),
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${widget.productItem.discount} OFF',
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
                    GradientButton(
                      buttonText: 'Add to Bag',
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
