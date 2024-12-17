import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/common_widgets/custom_border_widget.dart';
import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/assets_path.dart';
import '../../../../utils/constants/routes_name.dart';
import '../screen/arguments/product_details_args.dart';
import '../screen/Product_detail_screen.dart';

class ProductListWidget extends StatefulWidget {
  final String categoryName;
  final String imagePath;
  final String categoryText;
  final String productName;
  final String amount;
  final String offer;
  final String price;


  const ProductListWidget({
    required this.categoryName,
    required this.imagePath,
    required this.categoryText,
    required this.productName,
    required this.amount,
    required this.offer,
    required this.price,
    super.key,
  });

  @override
  _ProductListWidgetState createState() => _ProductListWidgetState();
}

class _ProductListWidgetState extends State<ProductListWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 178,
      child: Column(
        children: [
          Stack(
            children: [
              GradientBorderContainer(
                child: Container(
                  width: 178,
                  decoration: BoxDecoration(
                    // color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: GestureDetector(
                    onTap: () {
                      context.push(Routes.productDetailScreen,
                          extra: ProductScreenArgs(
                            samagriName: widget.productName,
                            imagePath: widget.imagePath,
                            categoryText: widget.categoryText,
                            amount: widget.amount,
                            offer: widget.offer,
                            price: widget.price,
                          ));
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          height: 130,
                          width: 138,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),  // Clip the image with the same radius
                            child: Image.network(
                              widget.imagePath,
                              height: 108,
                              width: 102,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      const SizedBox(height: 8),
                        Text(
                          widget.productName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              SvgIcons.starIcon,
                              height: 16,
                              width: 16,
                              fit: BoxFit.cover,
                            ),
                            Text(
                              widget.categoryText,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              widget.amount,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              widget.price,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              widget.offer,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFCD9738),
                              ),
                            ),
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
                  SvgIcons.favIcon,
                  height: 20,
                  width: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          CommonElevatedButton(
            label: 'Add to Cart',
            width: double.infinity,
            height: 29,
            onPressed: () {
              // Add your cart functionality here
            },
          ),
        ],
      ),
    );

  }
}