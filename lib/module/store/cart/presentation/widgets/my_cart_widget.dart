import 'package:daiv/utils/common_widgets/custom_border_widget.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyCartWidget extends StatefulWidget {
  final String cartImage;
  final String cartPrize;
  final String cartRating;
  final String cartName;
  final String cartDelivery;
  final String cartOffer;

  const MyCartWidget({
    super.key,
    required this.cartImage,
    required this.cartPrize,
    required this.cartRating,
    required this.cartName,
    required this.cartDelivery,
    required this.cartOffer,
  });

  @override
  MyCartWidgetState createState() => MyCartWidgetState();
}

class MyCartWidgetState extends State<MyCartWidget> {
  int quantity = 0;

  void decrementQuantity() {
    if (quantity > 0) {
      setState(() {
        quantity--;
      });
    }
  }

  void incrementQuantity() {
    setState(() {
      quantity++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: GradientBorderPainter(),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
        ),
        padding: EdgeInsets.all(12),
        child: Row(
          children: [
            // Cart image
            Image.network(
              widget.cartImage,
              width: 122,
              height: 121,
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      widget.cartName.isNotEmpty
                          ? widget.cartName
                          : 'Unknown Item',
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      widget.cartPrize.isNotEmpty ? widget.cartPrize : '₹0',
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      widget.cartRating,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      widget.cartOffer,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFCD9738),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Text(
                  widget.cartDelivery,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
                4.hGap,
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: quantity > 0
                          ? decrementQuantity
                          : null, // Disable tap if quantity is 0
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: CustomPaint(
                          painter: GradientBorderPainter(),
                          child: Center(
                            child: SvgPicture.asset(
                              SvgIcons.minus,
                              width: 11,
                              // height: 24,
                              color: quantity > 0
                                  ? Colors.black
                                  : Colors
                                      .grey, // Dimmed icon color when quantity is 0
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 60,
                      height: 40,
                      child: Center(
                        child: Text(
                          quantity.toString().padLeft(2, '0'),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    GestureDetector(
                      onTap: incrementQuantity,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: CustomPaint(
                          painter: GradientBorderPainter(),
                          child: const Center(
                            child: Text(
                              '+',
                              style: TextStyle(
                                fontSize: 24,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
