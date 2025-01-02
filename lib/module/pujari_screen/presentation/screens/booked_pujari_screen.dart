import 'package:daiv/module/pujari_screen/presentation/widgets/booked_pujari_widget.dart';
import 'package:daiv/module/pujari_screen/presentation/widgets/pujari_bill_summary_widget.dart';
import 'package:daiv/utils/common_widgets/common_border.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';

class BookedPujariScreen extends StatefulWidget {
  @override
  _BookedPujariScreenState createState() => _BookedPujariScreenState();
}

final List<Map<String, String>> information = [
  {
    "image": AssetsPath.bookedpujari,
    "name": "Kishan ji",
    "experiance": "Experiance :",
    'years': '8 Years',
    'order': 'Order :',
    'orderID': 'ABCD1234',
    'Date': 'Date:7th october 2024',
    'time': 'Time: 7:30 AM',
    'ratings': 'Ratings:',
    'rate': '4.2',
    'headline1': 'Puja Description',
    'headline2': 'Puja Samagri',
    'description':
        'Maa Baglamukhi Puja is a sacred Hindu ritual dedicated to the worship of Maa Baglamukhi, a powerful goddess known for her ability to protect and annihilate negativity. Her puja vidhi involves specific rituals, mantras, and offerings that hold deep significance in Hindu tradition.',
    'headline3': 'Puja Location',
    'location':
        'A-416/2, Greenfield Apartments, Whitfield, \nBengaluru, Karnataka - 560102\nContact - 9608904357',
  },
];

final List<Map<String, String>> items = [
  {'itemName': 'Item total', 'itemAmount': '₹1400'},
  {'itemName': 'Tax', 'itemAmount': '₹100'},
  {'itemName': 'Coupon Discount', 'itemAmount': '-50'},
  {'itemName': 'Platform fee', 'itemAmount': '+50'},
  {'itemName': 'Saving using Mudras', 'itemAmount': '-50'},
  {'itemName': 'Total Amount', 'itemAmount': '₹1350'},
];

class _BookedPujariScreenState extends State<BookedPujariScreen> {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(title: 'Booked Pujari'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Display Booked Pujari Information
              ...information.map((info) {
                return BookedPujariWidget(
                  imagePath: info['image']!,
                  name: info['name']!,
                  experiance: info['experiance']!,
                  years: info['years']!,
                  order: info['order']!,
                  orderID: info['orderID']!,
                  Date: info['Date']!,
                  time: info['time']!,
                  rating: info['ratings']!,
                  rate: info['rate']!,
                  headline1: info['headline1']!,
                  headline2: info['headline2']!,
                  description: info['description']!,
                  headline3: info['headline3']!,
                  location: info['location']!,
                );
              }).toList(),

              // Bill Summary Section
              const Padding(
                padding: EdgeInsets.only(left: 12.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Billing',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12),
              CustomPaint(
                painter: GradientBorderPainter(),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      String itemAmount = items[index]['itemAmount'] ?? '';
                      bool isNegative = itemAmount.contains('-');
                      return PujariBillSummaryWidget(
                        itemName: items[index]['itemName'] ?? '',
                        itemAmount: itemAmount,
                        itemAmountColor:
                            isNegative ? Colors.green : Colors.black,
                      );
                    },
                  ),
                ),
              ),

              SizedBox(
                height: 16,
              ),
              Container(
                width: 393,
                height: 53,
                child: CommonElevatedButton(
                  label: 'Download Receipt',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
