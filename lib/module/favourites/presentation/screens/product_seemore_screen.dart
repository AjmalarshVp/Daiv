import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../common_import.dart';
import '../../data/product_model.dart';
import '../widgets/product_showmore_widget.dart';

class ProductSeemoreScreen extends StatefulWidget {
  const ProductSeemoreScreen({Key? key}) : super(key: key);

  @override
  _ProductSeemoreScreenState createState() => _ProductSeemoreScreenState();
}

class _ProductSeemoreScreenState extends State<ProductSeemoreScreen> {
  final List<ProductItem> products = [
    ProductItem(
      imageUrl: "assets/png/agarbatti.png",
      productName: "Agarbatthi Packet ",
      rating: 4.5,
      numberOfRatings: 120,
      price: 999,
      scratchedPrice: 1299,
      discount: "50%",
    ),
    ProductItem(
      imageUrl: "assets/png/betel_leaf.png",
      productName: "Betel Leaf",
      rating: 4.0,
      numberOfRatings: 85,
      price: 899,
      scratchedPrice: 1199,
      discount: "25%",
    ),
    ProductItem(
      imageUrl: "assets/png/agarbatti.png",
      productName: "Agarbatthi Packet ",
      rating: 4.5,
      numberOfRatings: 120,
      price: 999,
      scratchedPrice: 1299,
      discount: "50%",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: appLocalization.products),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              // padding: const EdgeInsets.symmetric(horizontal: 40,vertical: 10),
              padding: const EdgeInsets.only(right: 2, left: 30, top: 30),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 0.15,
                mainAxisSpacing: 8.0,
                childAspectRatio: 0.65,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return ProductShowmoreWidget(
                  productItem: products[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
