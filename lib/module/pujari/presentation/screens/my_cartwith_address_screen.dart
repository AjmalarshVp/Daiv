import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/pujari/presentation/arguments/my_cart_pujari_args.dart';
import 'package:daiv/module/pujari/presentation/widgets/my_cart_widget.dart';
import 'package:daiv/module/pujari/presentation/widgets/pujari_bill_summary_widget.dart';
import 'package:daiv/module/pujari/presentation/widgets/pujari_shipping_address_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/constants/routes_name.dart';
import 'cart_without_address_screen.dart';

class MyCartPujariScreen extends StatefulWidget {
  final MyCartPujariArgs args;

  const MyCartPujariScreen({
    Key? key,
    required this.args,
  }) : super(key: key);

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
    {'itemName': 'Pujari Price', 'itemAmount': '₹1400'},
    {'itemName': 'Puja Items', 'itemAmount': '₹100'},
    {'itemName': 'Tax ', 'itemAmount': '-50'},
    // {'itemName': 'Platform fee', 'itemAmount': '+50'},
    {'itemName': 'Saving using Mudras', 'itemAmount': '-50'},
    {'itemName': 'Total Amount', 'itemAmount': '₹1350'},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return CustomScaffold(
      backgroundColor: Colors.transparent,
      appBar: CustomAppBar(
        title: 'My Cart',
        backGroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(right: 6.w, left: 6.w),
            child: Column(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 12.0),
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
                          const SizedBox(height: 12),
                        ],
                      ),
                    );
                  },
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: PujariShippingAddressWidget(
                    redeemText: 'Redeem 50 Mudras',
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 12.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Bill Summary',
                      style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                          fontFamily: "CabinetGrotesk"),
                    ),
                  ),
                ),
                12.hGap,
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
                      itemAmountColor: isNegative
                          ? Colors.green
                          : Colors
                              .black, // Apply red color for negative amounts
                    );
                  },
                ),
                125.hGap,
              ],
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        color: Colors.transparent,
        child: Container(
          height: 110.h,
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                  topRight: Radius.circular(15), topLeft: Radius.circular(15)),
              color: Colors.white),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: CommonElevatedButton(
                width: MediaQuery.of(context).size.width,
                onPressed: () {
                  // context.push(
                  //   Routes.cartWithoutAddressScreen,
                  //   extra: MyCartPujariArgs(
                  //     imagepath: widget.args.imagepath,
                  //     pujariName: widget.args.pujariName,
                  //     selectedPrize: 'selectedPrize',
                  //     selectedPreference: 'selectedPreference',
                  //   ),
                  // );
                },
                label: 'Proceed to Checkout',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
