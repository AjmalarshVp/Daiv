import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/assets_path.dart';
import '../../../../utils/constants/routes_name.dart';

class PujariShippingAddressWidget extends StatefulWidget {
  final String redeemText;

  const PujariShippingAddressWidget({Key? key, required this.redeemText})
      : super(key: key);

  @override
  _PujariShippingAddressWidgetState createState() =>
      _PujariShippingAddressWidgetState();
}

class _PujariShippingAddressWidgetState
    extends State<PujariShippingAddressWidget> {
  bool isChecked = false;
  final TextEditingController _usernameController =
      TextEditingController(); // Controller for the username text field

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 12),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Puja Location',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                    fontFamily: 'Cabinet Grotesk',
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
                        offset: Offset(2, 2),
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
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: GestureDetector(
                          onTap: () {
                            context.push(Routes.pujariAddAddressScreen);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                SvgIcons.plus2,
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
                SizedBox(height: 24),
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
                              AssetsPath.mudrapng,
                              height: 24,
                              width: 24,
                              fit: BoxFit.contain,
                            ),
                            SizedBox(width: 8),
                            Text(
                              widget.redeemText,
                              style: const TextStyle(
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
                              : SvgIcons.checkbox2,
                          height: 24,
                          width: 24,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 24),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'Add special puja instructions',
                        style: TextStyle(
                          fontSize: 18,
                          fontFamily: 'Cabinet Grotesk',
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    // CustomPaint(
                    //   painter: GradientBorderPainter(),
                    //   child: Container(
                    //     padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    //     decoration: BoxDecoration(
                    //       color: Colors.transparent,
                    //       border: Border.all(
                    //         color: Colors.grey,
                    //         width: 1,
                    //       ),
                    //       borderRadius: BorderRadius.circular(12),
                    //     ),
                    //     child: const Row(
                    //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //       children: [
                    //         Row(
                    //           children: [
                    //             Text(
                    //               'Text',
                    //               style: TextStyle(
                    //                 fontSize: 16,
                    //                 color: Colors.grey,
                    //               ),
                    //             ),
                    //           ],
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: SizedBox(
                    // width: 373,
                    child: TextField(
                      controller: _usernameController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Colors.grey,
                            width: 1.0,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Colors.grey,
                            width: 1,
                          ),
                        ),
                        hintText: 'Text',
                        hintStyle: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
