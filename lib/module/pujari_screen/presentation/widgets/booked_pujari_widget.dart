import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BookedPujariWidget extends StatefulWidget {
  final String imagePath;
  final String name;
  final String experiance;
  final String years;
  final String order;
  final String orderID;
  final String Date;
  final String time;
  final String rating;
  final String rate;
  final String headline1;
  final String headline2;
  final String description;
  final String headline3;
  final String location;

  const BookedPujariWidget({
    Key? key,
    required this.imagePath,
    required this.name,
    required this.experiance,
    required this.years,
    required this.order,
    required this.orderID,
    required this.Date,
    required this.time,
    required this.rating,
    required this.rate,
    required this.headline1,
    required this.headline2,
    required this.description,
    required this.headline3,
    required this.location,
  }) : super(key: key);

  @override
  State<BookedPujariWidget> createState() => _BookedPujariWidgetState();
}

class _BookedPujariWidgetState extends State<BookedPujariWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    widget.imagePath,
                    width: 97,
                    height: 112,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.name,
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            widget.experiance,
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'Manrope',
                                color: Color(0xFF67687C)),
                          ),
                          SizedBox(width: 4),
                          Text(
                            widget.years,
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'Manrope',
                                color: Color(0xFF67687C)),
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            widget.rating,
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'Manrope',
                                color: Color(0xFF67687C)),
                          ),
                          SizedBox(width: 4),
                          Text(
                            widget.rate,
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'Manrope',
                                color: Color(0xFF67687C)),
                          ),
                          SizedBox(width: 8),
                          SvgPicture.asset(
                            SvgIcons.starIcon,
                            width: 16,
                            height: 16,
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            widget.order,
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'Manrope',
                                color: Color(0xFF67687C)),
                          ),
                          SizedBox(width: 4),
                          Text(
                            widget.orderID,
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'Manrope',
                                color: Color(0xFF67687C)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.Date,
                  style: TextStyle(fontSize: 14),
                ),
                SizedBox(height: 4),
                Text(
                  widget.time,
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              widget.headline1,
              style: TextStyle(
                fontSize: 20,
                color: Colors.black,
                fontFamily: 'Cabinet Grotesk',
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(
                  horizontal: 8, vertical: 4), // Padding inside the border
              child: const Text(
                'Bhaglamukhi Pooja Havan',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(
              widget.description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
                fontFamily: 'Manrope',
              ),
            ),
            SizedBox(height: 16),
            Text(
              widget.headline2,
              style: TextStyle(
                fontSize: 20,
                color: Colors.black,
                fontFamily: 'Cabinet Grotesk',
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Container(
              decoration: BoxDecoration(
                color: Color(0xFFF5F5F8),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Download',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SvgPicture.asset(
                    SvgIcons.downloadicon,
                    width: 24,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Text(
              widget.headline3,
              style: TextStyle(
                fontSize: 20,
                color: Colors.black,
                fontFamily: 'Cabinet Grotesk',
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Container(
              decoration: BoxDecoration(
                color: Color(0xFFF5F5F8),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              child: Text(
                widget.location,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 160,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white, // Background color
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x33000000),
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Center(
                    child: Text(
                      'RATE US',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black, // Text color
                      ),
                    ),
                  ),
                ),
                Container(
                  width: 163,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white, // Background color
                    boxShadow: [
                      BoxShadow(
                        color:
                            Color(0x33000000), // Box shadow color (#00000033)
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                    borderRadius:
                        BorderRadius.circular(8), // Optional: Rounded corners
                  ),
                  child: Center(
                    child: Text(
                      'CHAT WITH US',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black, // Text color
                      ),
                    ),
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
