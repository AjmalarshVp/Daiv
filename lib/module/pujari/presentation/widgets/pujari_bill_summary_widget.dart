import 'package:flutter/material.dart';

class PujariBillSummaryWidget extends StatefulWidget {
  final String itemName;
  final String itemAmount;
  final Color itemAmountColor;



  PujariBillSummaryWidget({required this.itemName, required this.itemAmount,required this.itemAmountColor,});

  @override
  _PujariBillSummaryWidgetState createState() => _PujariBillSummaryWidgetState();
}

class _PujariBillSummaryWidgetState extends State<PujariBillSummaryWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 8.0,),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.itemName,
                style:

                TextStyle(
                  fontSize: 16,
                  fontWeight: widget.itemName == 'Total Amount'
                      ? FontWeight.bold
                      : FontWeight.w400,
                  fontFamily: "Manrope",
                  color: Colors.black,
                ),
              ),
              Text(
                widget.itemAmount,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: widget.itemAmountColor,
                  fontFamily: "CabinetGrotesk"
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}