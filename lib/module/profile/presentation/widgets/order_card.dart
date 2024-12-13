import 'package:daiv/module/astro/presentation/screens/astro_details_screen.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/assets_path.dart';
import '../screens/order_deatial.dart';

// Model class for your data
class DataModel {
  final String title;
  final String subtitle1;
  final String subtitle2;
  final String status;
  final String? location; // Optional location field

  DataModel({
    required this.title,
    required this.subtitle1,
    required this.subtitle2,
    required this.status,
    this.location, // location can be null
  });
}

class MyOrderCard extends StatelessWidget {
  final DataModel data; // Data passed to this widget

  void handleOrderTap(BuildContext context, String status) {
    if (status == "Cancelled") {
      navigateToCancelledPage(context);
    } else if (status == "Pending") {
      navigateToPendingPage(context);
    } else if (status == "Successful") {
      navigateToSuccessfulPage(context);
    }
  }

// Function for navigating to Pending Pooja Page

  void navigateToCancelledPage(BuildContext context) {
    // Dummy data to pass
    String poojariName = "Kishan Ji";
    String item = "Ordered";
    String orderid = "ABC123456";
    String poojabio =
        "Maa Baglamukhi Puja is a sacred Hindu ritual dedicated to the worship of Maa Baglamukhi...";
    String poojaName = "Baglamukhi Pooja Havan";
    String experience = "8";
    String rating = "4.3";
    String date = "7th October 2024";
    String Time = "7:30 AM";
    String categories = "Booked Pujari";
    String status = "Cancelled"; // Example status
    List<Map<String, String>> statusDetails = [
      {'status': 'Order Placed', 'date': '2024-12-10'},
      {'status': 'Shipped', 'date': '2024-12-11'},
      {'status': 'Out for Delivery', 'date': ''},
      {'status': 'Delivered', 'date': ''},
    ];
    String poojaLocation =
        "A-416/2, Greenfield Apartments, Bengaluru, Karnataka - 560102";
    String poojaPrize = "2000";
    String items = "1000";
    String tax = "200";
    String typeofOrder = "order";
    String couponDiscount = "150";
    String mudrasSaving = "100";
    String platformFee = "50";
    String totalAmount = "3000";
    String poojaImage =
        AssetsPath.mudraTopCoin; // Replace with actual image path

    // Navigate and pass data
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PoojaDetailsPage(
          poojaName: poojaName,
          experience: experience,
          rating: rating,
          date: date,
          Time: Time,
          item: item,
          statusDetails: statusDetails,
          poojaLocation: poojaLocation,
          poojaPrize: poojaPrize,
          items: items,
          categories: categories,
          tax: tax,
          couponDiscount: couponDiscount,
          mudrasSaving: mudrasSaving,
          platformFee: platformFee,
          totalAmount: totalAmount,
          status: status,
          typeofOrder: typeofOrder,
          poojaImage: poojaImage,
          poojariName: poojariName,
          orderid: orderid,
          poojabio: poojabio,
        ),
      ),
    );
  }

  void navigateToPendingPage(BuildContext context) {
    // Dummy data to pass
    String poojariName = "Kishan Ji";
    String item = "Ordered";
    String orderid = "ABC123456";
    String poojabio =
        "Maa Baglamukhi Puja is a sacred Hindu ritual dedicated to the worship of Maa Baglamukhi...";
    String poojaName = "Baglamukhi Pooja Havan";
    String experience = "8";
    String rating = "4.3";
    String date = "7th October 2024";
    String Time = "7:30 AM";
    String categories = "Pujari";
    String status = "Pending"; // Example status
    List<Map<String, String>> statusDetails = [
      {'status': 'Order Placed', 'date': '2024-12-10'},
      {'status': 'Shipped', 'date': '2024-12-11'},
      {'status': 'Out for Delivery', 'date': ''},
      {'status': 'Delivered', 'date': ''},
    ];
    String poojaLocation =
        "A-416/2, Greenfield Apartments, Bengaluru, Karnataka - 560102";
    String poojaPrize = "2000";
    String items = "1000";
    String tax = "200";
    String typeofOrder = "Seva";
    String couponDiscount = "150";
    String mudrasSaving = "100";
    String platformFee = "50";
    String totalAmount = "3000";
    String poojaImage =
        "assets/quiz_card.png"; // Replace with actual image path

    // Navigate and pass data
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PoojaDetailsPage(
          poojaName: poojaName,
          experience: experience,
          rating: rating,
          date: date,
          Time: Time,
          item: item,
          statusDetails: statusDetails,
          poojaLocation: poojaLocation,
          poojaPrize: poojaPrize,
          items: items,
          categories: categories,
          tax: tax,
          couponDiscount: couponDiscount,
          mudrasSaving: mudrasSaving,
          platformFee: platformFee,
          totalAmount: totalAmount,
          status: status,
          typeofOrder: typeofOrder,
          poojaImage: poojaImage,
          poojariName: poojariName,
          orderid: orderid,
          poojabio: poojabio,
        ),
      ),
    );
  }

// Function for navigating to Successful Pooja Page
  void navigateToSuccessfulPage(BuildContext context) {
    // Dummy data to pass
    String poojariName = "Kishan Ji";
    String item = "Booked Poojri";
    String orderid = "ABC123456";
    String poojabio =
        "Maa Baglamukhi Puja is a sacred Hindu ritual dedicated to the worship of Maa Baglamukhi, a powerful goddess known for her ability to protect and annihilate negativity. Her puja vidhi involves specific rituals, mantras, and offerings that hold deep significance in Hindu tradition.";
    String poojaName = "Baglamukhi Pooja Havan";
    String experience = "8";
    String rating = "4.3";
    String date = "7th October 2024";
    String Time = "7:30 AM";
    String categories = "Booked Pujari";
    String status = "Successful"; // Example status
    List<Map<String, String>> statusDetails = [
      {'status': 'Order Placed', 'date': ''},
      {'status': 'Shipped', 'date': ''},
      {'status': 'Out for Delivery', 'date': ''},
      {'status': 'Delivered', 'date': ''},
    ];
    String poojaLocation =
        "A-416/2, Greenfield Apartments, Bengaluru, Karnataka - 560102";
    String poojaPrize = "2000";
    String items = "1000";
    String tax = "200";
    String typeofOrder = "Booked Pujari";
    String couponDiscount = "150";
    String mudrasSaving = "100";
    String platformFee = "50";
    String totalAmount = "3000";
    String poojaImage =
        "assets/poojari_image.png"; // Replace with actual image path

    // Navigate and pass data
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PoojaDetailsPage(
          poojaName: poojaName,
          experience: experience,
          rating: rating,
          date: date,
          Time: Time,
          item: item,
          statusDetails: statusDetails,
          poojaLocation: poojaLocation,
          poojaPrize: poojaPrize,
          items: items,
          categories: categories,
          tax: tax,
          couponDiscount: couponDiscount,
          mudrasSaving: mudrasSaving,
          platformFee: platformFee,
          totalAmount: totalAmount,
          status: status,
          typeofOrder: typeofOrder,
          poojaImage: poojaImage,
          poojariName: poojariName,
          orderid: orderid,
          poojabio: poojabio,
        ),
      ),
    );
  }

  MyOrderCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Left Column with title and subtitles
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.title,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black, // Apply the desired color
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '${data.subtitle1}',
                    style: TextStyle(
                      fontSize: 18,
                      // fontWeight: FontWeight.bold,
                      color: Colors.grey.shade600, // Apply the desired color
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '${data.subtitle2}',
                    style: TextStyle(
                      fontSize: 16,
                      // fontWeight: FontWeight.bold,
                      color: Colors.grey.shade500, // Apply the desired color
                    ),
                  ),
                  // Display location if available

                  if (data.location != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            SvgIcons
                                .location, // Replace with your actual icon asset
                            height: 30, // Set the size of the icon as needed
                            width: 30,
                          ),

                          SizedBox(
                              width: 8), // Space between the icon and the text
                          Text(
                            '${data.location}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color:
                                  Color(0xFFAE6F29), // Apply the desired color
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 40,
                  width: 120,
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: data.status == 'Successful'
                        ? LinearGradient(
                            colors: [
                              const Color(0x6615FF00)
                                  .withOpacity(0.10), // Green with 10% opacity
                              Colors.white,
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          )
                        : data.status == 'Pending'
                            ? LinearGradient(
                                colors: [
                                  Color(0x66E5E506), // Yellow with 40% opacity
                                  Colors.white,
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              )
                            : data.status == 'Cancelled'
                                ? LinearGradient(
                                    colors: [
                                      const Color(0x66FF0000).withOpacity(
                                          0.10), // Red with 10% opacity
                                      Colors.white,
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  )
                                : LinearGradient(
                                    colors: [
                                      Colors
                                          .white, // Default gradient for other cases
                                      Colors.white,
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                  ),
                  child: Center(
                    // Center the text
                    child: Text(
                      data.status,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                30.hGap,
                CustomSvgIcons(
                  onTap: () {
                    print("tapping ${data.status}   ");
                    handleOrderTap(context,
                        data.status); // Call handleOrderTap with the status
                  },
                  icon: SvgIcons.view_more,
                  height: 70,
                  width: 70,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
