import 'package:flutter/material.dart';

class ProductSpeceficationWidget extends StatefulWidget {
  final String specification;
  final String information;

  const ProductSpeceficationWidget({
    required this.specification,
    required this.information,
    Key? key,
  }) : super(key: key);

  @override
  _ProductSpeceficationWidgetState createState() => _ProductSpeceficationWidgetState();
}

class _ProductSpeceficationWidgetState extends State<ProductSpeceficationWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom:0,),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
               Text(
                widget.information,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                widget.specification,
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            ],
          ),
          ],
          ),
        );
      }
    }
