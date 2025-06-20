import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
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
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          12.hGap,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Shipping Address',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                  fontFamily: 'CabinetGrotesk',
                ),
              ),
              8.hGap,
              GestureDetector(
                onTap: () {
                  context.push(Routes.ecommAddressLandingScreen);
                },
                child: Container(
                  height: 55.h,
                  decoration: BoxDecoration(
                      color: Color(0xFFFFFFFF),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 8,
                          offset: Offset(2, 2),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(8),
                      gradient: const LinearGradient(colors: [
                        Color(0xffAE6F29),
                        Color(0xffF2CF66),
                        Color(0xffFFD55D),
                        Color(0xffCD9738),
                      ])
                      // image: DecorationImage(
                      //     image: AssetImage(AssetsPath.goldenButtonBG,),fit: BoxFit.fill),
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
                        padding:
                            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        child: GestureDetector(
                          onTap: () {
                            context.push(Routes.ecommAddressLandingScreen);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                SvgIcons.plus2,
                                height: 16,
                                width: 16,
                                color: Colors.black,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Add Address',
                                style: style.bold16,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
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



              18.hGap,
            ],
          ),
        ],
      ),
    );
  }
}
