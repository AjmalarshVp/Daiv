import 'package:daiv/pujari_screen/presentation/screens/pujari_add_address_screen.dart';
import 'package:daiv/pujari_screen/presentation/widgets/pujari_bill_summary_widget.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/constants/assets_path.dart';
import '../../../utils/constants/routes_name.dart';
import '../arguments/my_cart_pujari_args.dart';
import '../widgets/my_cart_widget.dart';
import '../widgets/pujari_shipping_address_widget.dart';
import 'cart_without_address_screen.dart';

class MyCartPujariScreen extends StatefulWidget {
  final MyCartPujariArgs args;
  const MyCartPujariScreen({Key? key, required this.args,}) : super(key: key);

  @override
  _MyCartPujariScreenState createState() => _MyCartPujariScreenState();
}

class _MyCartPujariScreenState extends State<MyCartPujariScreen> {
  List<Map<String, String>> cartItems = [
    {
      'productImage': AssetsPath.ramkishan,
      'productPrize': '₹800',
      'productRating': '₹1600',
      'productName': 'Item Name',
      'productoffer': '₹50 OFF',
      'productDelivery': 'Delivery by 8 days',
    },
  ];


  List<String> itemDetails = [
    'Scheduled for 7 Oct 2024',
    'Time : 05:00 AM',
    'Offline',
  ];


  final List<Map<String, String>> items = [
    {'itemName': 'Item total', 'itemAmount': '₹1400'},
    {'itemName': 'Tax', 'itemAmount': '₹100'},
    {'itemName': 'Coupon Discount', 'itemAmount': '-50'},
    {'itemName': 'Platform fee', 'itemAmount': '+50'},
    {'itemName': 'Saving using Mudras', 'itemAmount': '-50'},
    {'itemName': 'Total Amount', 'itemAmount': '₹1350'},
  ];


  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'My Cart',
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                    child: Column(
                      children: [
                        MyCartWidget(
                            cartImage: widget.args.imagepath,
                            PujariName: widget.args.pujariName,
                          selectedPrize: widget.args.selectedPrize,
                          selectedPreference: widget.args.selectedPreference,
                          mode: itemDetails[2],
                          timeslot: itemDetails[1],
                          scheduleDate: itemDetails[0],
                        ),
                        SizedBox(height: 12),
                      ],
                    ),
                  );
                },
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: PujariShippingAddressWidget(redeemText: 'Redeem 50 Mudras',),
              ),
              SizedBox(height: 16,),
              const Padding(
                padding: EdgeInsets.only(left: 12.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Bill Summary',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  String itemAmount = items[index]['itemAmount'] ?? '';
                  bool isNegative = itemAmount.contains('-');
                  return PujariBillSummaryWidget(
                    itemName: items[index]['itemName'] ?? '',
                    itemAmount: itemAmount,
                    itemAmountColor: isNegative ? Colors.green : Colors.black, // Apply red color for negative amounts
                  );
                },
              ),
              SizedBox(height: 8,),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CommonElevatedButton(
                  // onPressed: () {
                  //   context.push(Routes.CartWithoutAddressScreen,
                  //     extra: MyCartPujariArgs(
                  //       imagepath: widget.args.imagepath,
                  //       pujariName: widget.args.pujariName,
                  //       selectedPrize: 'selectedPrize',
                  //       selectedPreference: 'selectedPreference',
                  //     ),
                  //   );
                  // },
                  label: 'Proceed to Checkout',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}