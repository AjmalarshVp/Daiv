import 'package:flutter/material.dart';

class ProductDescriptionWidget extends StatefulWidget {
  final String brand;
  final String description;

  const ProductDescriptionWidget({
    required this.brand,
    required this.description,
    super.key,
  });

  @override
  ProductDescriptionWidgetState createState() =>
      ProductDescriptionWidgetState();
}

class ProductDescriptionWidgetState extends State<ProductDescriptionWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              widget.brand,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(width: 28),
            Text(
              widget.description,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
