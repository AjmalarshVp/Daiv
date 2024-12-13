import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import 'package:daiv/module/seva/presentation/widgets/donation_items_widget.dart';

import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';

class DonationScreen extends StatefulWidget {
  @override
  _DonationScreenState createState() => _DonationScreenState();
}

class _DonationScreenState extends State<DonationScreen> {
  double totalAmount = 3600.0;
  int itemCount = 3;
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                ),
              ],
            ),
          ),



          if (isExpanded)
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: MediaQuery.of(context).size.height * 0.8,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          TextWidget(
                            textContent: "Review",
                            tStyle: style.bold16!.copyWith(
                              color: Colors.black,
                            ),
                          ),


                          200.wGap,
                          Align(
                            alignment: Alignment.topRight,
                            child: CustomSvgIcons(
                              onTap: () {
                                Navigator.of(context).pop();
                              },
                              icon: SvgIcons.closeIcon,
                            ),
                          ),
                        ],
                      ),
                    ),

                    20.hGap,


                    Center(
                      child: DonationItemCard(
                        title: 'Donation',
                        itemName: 'Anna Danam',
                        amount: '₹ 2000',
                        onAddMorePressed: () {

                        },
                      ),
                    ),



                    Center(
                      child: DonationItemCard(
                        title: 'Prasadam',
                        itemName: 'Ladoo 1 kg',
                        amount: '₹ 800',
                        onAddMorePressed: () {

                        },
                      ),
                    ),



                    Center(
                      child: DonationItemCard(
                        title: 'Seva',
                        itemName: 'Archana Seva',
                        amount: '₹ 800',
                        onAddMorePressed: () {

                        },
                      ),
                    ),


                    50.hGap,
                  ],
                ),
              ),
            ),


          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 100.0,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,

                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '₹ ${totalAmount.toStringAsFixed(0)}',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            // SizedBox(width: 8),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  isExpanded = !isExpanded;
                                });
                              },
                              child: Icon(
                                isExpanded
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                              ),
                            ),
                          ],
                        ),


                        Text(
                          '$itemCount Items',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CommonElevatedButton(
                        label: 'Proceed',
                        color: Colors.white,
                        width: 250,

                        height: 55,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ]
      ),
    );
  }
}
