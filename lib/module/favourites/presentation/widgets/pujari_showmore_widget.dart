import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/favourites/data/pujari_model.dart';
import 'package:daiv/module/favourites/presentation/widgets/gradientborder_widget.dart';
import 'package:daiv/module/favourites/presentation/widgets/productitem_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';

class PujariShowmoreWidget extends StatefulWidget {
  final PujariModel pujariList;

  const PujariShowmoreWidget({
    Key? key,
    required this.pujariList,
  }) : super(key: key);

  @override
  State<PujariShowmoreWidget> createState() => _PujariShowmoreWidgetState();
}

class _PujariShowmoreWidgetState extends State<PujariShowmoreWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
               Padding(
                padding: const EdgeInsets.only(right: 10.0),
                child:
                Column(
                  children: [
                    CustomPaint(

                      painter: GradientBorderPainter(),
                      child:
                      Container(
                        height: 241,
                        width: 170,
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                children: [
                                  Center(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child: SizedBox(
                                        width: 108,
                                        height: 102,
                                        child: Image.asset(
                                          widget.pujariList.imageUrl,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 2,
                                    right: 2,
                                    child: CustomSvgIcons(
                                      icon: SvgIcons.favoriteheart,
                                      height: 20,
                                      width: 20,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              SizedBox(
                                width: 143,
                                child: Text(
                                  widget.pujariList.pujariName,
                                  textAlign: TextAlign.left,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                  style: const TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 6),
                              Row(
                                children: [

                                  Text(
                                    'Exp : ${widget.pujariList.experience}yrs (${widget.pujariList.location})',
                                    style: const TextStyle(
                                      fontFamily: 'Manrope',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff8D8E9F),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 6),

                              Row(
                                children: [
                                  Text(
                                    '₹${widget.pujariList.price} ',
                                    style: const TextStyle(
                                      fontFamily: 'Cabinet Grotesk',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  4.wGap,
                                  Text(
                                    'Onwards',
                                    style: const TextStyle(
                                      fontFamily: 'Cabinet Grotesk',
                                      fontSize: 11,
                                      color: Color(0xFF8D8E9F),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),


                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                    ),

                    const SizedBox(height: 4),
                    GradientButton(buttonText: 'Book Now', onPressed: () {  },)
                  ],
                ),

              ),

             ]
          ),
        ),

      ],
    );
  }
}
