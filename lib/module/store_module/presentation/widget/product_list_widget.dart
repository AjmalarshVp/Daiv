import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/assets_path.dart';

class ProductListWidget extends StatefulWidget {
  final String categoryName;
  final String imagePath;
  final String categoryText;
  final String productName;
  final String amount;


  const ProductListWidget({
    Key? key,
    required this.categoryName,
    required this.imagePath,
    required this.categoryText,
    required this.productName,
    required this.amount,


  }) : super(key: key);

  @override
  _ProductListWidgetState createState() => _ProductListWidgetState();
}

class _ProductListWidgetState extends State<ProductListWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child:
      Stack(
        children: [
          Container(
            width: 178,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 8,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.symmetric(vertical: 6.0),
            child: GestureDetector(
              // onTap: () {
              //   // Navigate to ProductDetailScreen when the column is tapped
              //   Navigator.push(
              //     context,
              //     MaterialPageRoute(builder: (context) => ProductDetailScreen()),
              //   );
              // },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    widget.imagePath,
                    height: 130,
                    width: 133,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.productName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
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
                        'assets/star_icon.svg', // Replace with your SVG path or widget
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
                      const Text(
                        '1600',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          decoration: TextDecoration.lineThrough, // To show the strike-through effect
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        '50% OFF',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFCD9738),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )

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
      )
    );

  }
}