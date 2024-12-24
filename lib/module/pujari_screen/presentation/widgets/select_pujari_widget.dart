import 'package:daiv/module/pujari_screen/presentation/arguments/select_pujari_args.dart';
import 'package:daiv/utils/common_widgets/common_border.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class SelectPujariWidget extends StatefulWidget {
  final String imagePath;
  final String experiance;
  final String categoryText;
  final String productName;
  final String place;

  const SelectPujariWidget({
    required this.imagePath,
    required this.categoryText,
    required this.productName,
    super.key,
    required this.experiance,
    required this.place,
  });

  @override
  _SelectPujariWidgetState createState() => _SelectPujariWidgetState();
}

class _SelectPujariWidgetState extends State<SelectPujariWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 178,
      child: Column(
        children: [
          Stack(
            children: [
              GradientBorderContainer(
                child: Container(
                  width: 162,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: GestureDetector(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          height: 130,
                          width: 138,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              widget.imagePath,
                              width: 343,
                              height: 245,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.productName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                            fontFamily: 'Cabinet Grotesk',
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.experiance,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Manrope',
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        Text(
                          widget.place,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Cabinet Grotesk',
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              SvgIcons.starIcon,
                              height: 16,
                              width: 16,
                              fit: BoxFit.cover,
                            ),
                            SizedBox(
                              width: 2,
                            ),
                            Text(
                              widget.categoryText,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                                fontFamily: 'Manrope',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        GestureDetector(
                          onTap: () {
                            context.push(
                              Routes.pujariProfileScreen,
                              extra: SelectPujariArgs(
                                pujariName: widget.productName,
                                experiance: widget.experiance,
                                place: widget.place,
                                ratings: widget.categoryText,
                                imagepath: widget.imagePath,
                              ),
                            );
                          },
                          child: const Text(
                            "See Profile",
                            style: TextStyle(
                              color: Color(0xFFFFA06329),
                              decoration: TextDecoration.underline,
                              decorationColor: Color(0xFFFFA06329),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 20,
                right: 10,
                child: SvgPicture.asset(
                  SvgIcons.favIcon,
                  height: 20,
                  width: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
