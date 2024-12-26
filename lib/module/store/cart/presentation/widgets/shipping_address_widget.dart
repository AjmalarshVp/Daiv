import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class ShippingAddress extends StatefulWidget {
  final String redeemText;

  const ShippingAddress({super.key, required this.redeemText});

  @override
  ShippingAddressState createState() => ShippingAddressState();
}

class ShippingAddressState extends State<ShippingAddress> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          12.hGap,
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Shipping Address',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: Color(0xFFFFFFFF),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(2, 2),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          width: 20,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        child: GestureDetector(
                          onTap: () {
                            context.push(Routes.ecommAddressLandingScreen);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                SvgIcons.plus,
                                height: 24,
                                width: 24,
                                color: Colors.black,
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Add Address',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // SizedBox(
                //   height: 24,
                // ),
                // CustomPaint(
                //   painter: GradientBorderPainter(),
                //   child: Container(
                //     padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //       children: [
                //         Row(
                //           children: [
                //             SvgPicture.asset(
                //               SvgIcons.coupon,
                //               width: 24,
                //               height: 24,
                //             ),
                //             SizedBox(width: 8),
                //             const Text(
                //               'View Coupons & Offers',
                //               style: TextStyle(
                //                 fontSize: 16,
                //                 fontWeight: FontWeight.bold,
                //                 color: Colors.black,
                //               ),
                //             ),
                //           ],
                //         ),
                //         SvgPicture.asset(
                //           SvgIcons.forwardArrow,
                //           width: 24,
                //           height: 24,
                //         ),
                //       ],
                //     ),
                //   ),
                // ),

                24.hGap,
                Container(
                  height: 52,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFAE6F29),
                        Color(0xFFF2CF66),
                        Color(0xFFFFEAAE),
                        Color(0xFFCD9738),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: EdgeInsets.all(1.5),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              AssetsPath.mudra,
                              height: 24,
                              width: 24,
                              fit: BoxFit.contain,
                            ),
                            SizedBox(width: 8),
                            Text(
                              widget.redeemText,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                        SvgPicture.asset(
                          isChecked
                              ? 'assets/icons/tick_icon.svg'
                              : SvgIcons.checkbox,
                          height: 24,
                          width: 24,
                          color: Colors.black, // Color for the tick/box
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
