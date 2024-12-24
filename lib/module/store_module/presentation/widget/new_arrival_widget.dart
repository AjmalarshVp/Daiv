import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/common_widgets/custom_button.dart';


  class NewArrival extends StatefulWidget {
  final String image;
  final String discountText;
  final String subtitle;
  final String title;


  const NewArrival({
  Key? key,
    required this.image,
    required this.discountText,
    required this.subtitle, required this.title,
  }) : super(key: key);
  @override
  _NewArrivalState createState() => _NewArrivalState();
}

class _NewArrivalState extends State<NewArrival> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                         SvgIcons.fire,
                          height: 20,
                          width: 20,
                        ),
                        SizedBox(width: 8),
                         Text(
                          widget.discountText,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
               Text(
                widget.title,
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Manrope'
                ),
              ),
              const SizedBox(height: 8),
               Text(
                widget.subtitle,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CommonElevatedButton(
                  label: 'Shop Now',
                  color: Colors.white,
                  width: 93,
                  height: 42,
                ),
              ),
            ],
          ),
          Stack(
            children: [
              Image.asset(
                  widget.image,
                height: 110,
              ),
              Positioned(
                right: 60,
                top: 50,
                child: Image.asset(
                  AssetsPath.ganesha1,
                  height: 94,
                  width: 63,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
