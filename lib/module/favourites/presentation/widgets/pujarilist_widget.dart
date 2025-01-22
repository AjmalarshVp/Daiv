import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/favourites/data/pujari_model.dart';
// import 'package:daiv/module/favourites/presentation/widgets/gradientborder_widget.dart';
import 'package:daiv/module/favourites/presentation/widgets/productitem_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../data/product_model.dart';

class PujarilistWidget extends StatefulWidget {
  final List<PujariModel> pujariList;

  const PujarilistWidget({
    Key? key,
    required this.pujariList,
  }) : super(key: key);

  @override
  State<PujarilistWidget> createState() => _PujarilistWidgetState();
}

class _PujarilistWidgetState extends State<PujarilistWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Pujari',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Manrope',
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.push(Routes.pujariShowmore);

                },
                child: Container(
                  padding: const EdgeInsets.all(4.0),
                  child: const Text(
                    "Show More",
                    style: TextStyle(
                      color: Color(0xFF8C5E26),
                      fontFamily: 'Manrope',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFF8C5E26),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: widget.pujariList.map((pujari) {
              return Padding(
                padding: const EdgeInsets.only(right: 10.0),
                child:
                Column(
                  children: [
                    CustomPaint(

                      // painter: GradientBorderPainter(),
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
                                          pujari.imageUrl,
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
                                  pujari.pujariName,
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
                                    'Exp : ${pujari.experience}yrs (${pujari.location})',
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
                                    '₹${pujari.price} ',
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

              );
            }).toList(),

          ),
        ),

      ],
    );
  }
}
