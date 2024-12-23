import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../utils/common_widgets/common_border_widget.dart';

class MyCartWidget extends StatefulWidget {
  final String cartImage;
  final String PujariName;
  final String selectedPrize;
  final String selectedPreference;
  final String scheduleDate;
  final String timeslot;
  final String mode;


  MyCartWidget({
    required this.cartImage,
    required this.PujariName,
    required this.selectedPrize,
    required this. selectedPreference,
    required this.mode,
    required this.timeslot,
    required this.scheduleDate,



  });

  @override
  _MyCartWidgetState createState() => _MyCartWidgetState();
}

class _MyCartWidgetState extends State<MyCartWidget> {
  int _currentIndex = 0;
  int quantity = 0;

  void decrementQuantity() {
    if (quantity > 0) {
      setState(() {
        quantity--;
      });
    }
  }

  void incrementQuantity() {
    setState(() {
      quantity++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: GradientBorderPainter(),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
        ),
        padding: EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 122,
              height: 121,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                // Apply gradient border
                border: Border.all(
                  width: 1, // Border width
                  color: Colors.transparent,
                ),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFAE6F29), // #AE6F29
                    Color(0xFFF2CF66), // #F2CF66
                    Color(0xFFFFEAAE), // #FFEAAE
                    Color(0xFFCD9738), // #CD9738
                  ],
                  stops: [0.0, 0.4, 0.7, 1.0],
                ),
              ),
              child: ClipOval(
                child: Container(
                  width: 120,
                  height: 120,
                  color: Colors.white,
                  child: Image.asset(
                    widget.cartImage,
                    width: 120,
                    height: 120,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      widget.PujariName.isNotEmpty ? widget.PujariName : '₹0',
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        fontFamily: 'Cabinet Grotesk',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      widget.selectedPrize,
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      widget.selectedPreference,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Text(
                  widget.scheduleDate ,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 4),
                 Text(
                  widget.timeslot ,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 4),
                 Text(
                  widget.mode,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 4,),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey,
                      width: 1, // Border width
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Bhaglamukhi Pooja Havan',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          fontFamily: 'Manrope'
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}