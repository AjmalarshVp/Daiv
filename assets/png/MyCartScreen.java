import 'package:flutter/material.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/constants/assets_path.dart';
import '../widget/my_cart_widget.dart';

class MyCartScreen extends StatefulWidget {
  @override
  _MyCartScreenState createState() => _MyCartScreenState();
}

class _MyCartScreenState extends State<MyCartScreen> {
  List<Map<String, String>> cartItems = [
    {
      'productImage': AssetsPath.product,
      'productPrize': '₹800',
      'productRating': '₹1600',
      'productName': 'Item Name',
      'productoffer': '₹50 OFF'
    },
    {
      'productImage': AssetsPath.product,
      'productPrize': '₹800',
      'productName': 'Item Name',
      'productRating': '₹1600',
      'productoffer': '₹50 OFF'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'My Cart',
      ),
      body: SafeArea(
        child: ListView.builder(
          itemCount: cartItems.length, // Dynamic item count
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0), // Padding for the widget
              child: Column(
                children: [
                  MyCartWidget(
                    cartImage: cartItems[index]['productImage']!,
                    cartPrize: cartItems[index]['productPrize']!,
                    cartRating: cartItems[index]['productRating']!,
                    cartName: cartItems[index]['productName']!,
                  ),
                  SizedBox(height: 12), // Space between items
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
