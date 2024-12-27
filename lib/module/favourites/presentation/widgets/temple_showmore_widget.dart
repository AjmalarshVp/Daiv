import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../data/temple_model.dart';
import 'gradientborder_widget.dart';

class TempleShowmoreWidget extends StatefulWidget {
  final List<TempleItem> templeItem;

  const TempleShowmoreWidget({
    Key? key,
    required this.templeItem,
  }) : super(key: key);

  @override
  State<TempleShowmoreWidget> createState() => _TempleShowmoreWidgetState();
}

class _TempleShowmoreWidgetState extends State<TempleShowmoreWidget> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:
             widget.templeItem.map((templeItem) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0,right: 12,left: 12),
                  child: CustomPaint(
                    painter: GradientBorderPainter(),
                    child: Container(
                      width: double.infinity,
                      height: 298,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    templeItem.imageUrl,
                                    width: double.infinity,
                                    height: 190,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  right: 4,
                                  top: 4,
                                  child: IconButton(
                                    icon: CustomSvgIcons(
                                        icon: SvgIcons.favoriteheart),
                                    onPressed: () {},
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              templeItem.templeName,
                              style: const TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text(
                                  templeItem.deityName,
                                  style: const TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 12,
                                    color: Color(0xff020101),
                                  ),
                                ),

                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    CustomSvgIcons(
                                      icon: SvgIcons.location,
                                      width: 16,
                                      height: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      templeItem.location,                                style: const TextStyle(
                                      fontFamily: 'Manrope',
                                      fontSize: 12,
                                      color: Color(0xff020101),
                                    ),
                                    ),
                                  ],
                                ),

                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
    );



  }
}
