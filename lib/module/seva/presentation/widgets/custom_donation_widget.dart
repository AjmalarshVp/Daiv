import 'package:flutter/material.dart';

class CustomDonationCard extends StatefulWidget {
  final String title;
  final String description;
  final String amount;

  CustomDonationCard({
    required this.title,
    required this.description,
    required this.amount,
  });

  @override
  State<CustomDonationCard> createState() => _CustomDonationCardState();
}

class _CustomDonationCardState extends State<CustomDonationCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6.0),
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 6.0),
          Text(
            widget.description,
            style: TextStyle(
              fontSize: 13.0,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 6.0),
          Text(
            widget.amount,
            style: TextStyle(
              fontSize: 13.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
