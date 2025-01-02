import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/module/favourites/presentation/widgets/gradientborder_widget.dart';
import 'package:daiv/module/favourites/presentation/widgets/productitem_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/divine_widget.dart';
import 'package:daiv/module/seva/data/donation_temple_screen_args.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_details_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_widgets.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_field.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../utils/common_widgets/custom_border_widget.dart';

class DonationTempleScreen extends StatefulWidget {
  const DonationTempleScreen({super.key, required this.args});
  final DonationTempleScreenArgs args;

  @override
  State<DonationTempleScreen> createState() => _DonationTempleScreenState();
}

class _DonationTempleScreenState extends State<DonationTempleScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: widget.args.temple.templeName ?? ''),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TempleImage(
                templeImages: [widget.args.temple.templeThumbnailUrl ?? ''],
              ),
              10.hGap,
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            widget.args.temple.templeName ?? '',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(width: 10),
                        CustomButton(
                          label: 'Join',
                          textColor: Colors.black,
                          bgColor: Colors.white,
                          onPressed: () {},
                        )
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      widget.args.temple.mainDeityName ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      widget.args.temple.address ?? '',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 2),
                    GestureDetector(
                      onTap: () {
                        // context.push(Routes.sevaSeeMoreScreen);
                      },
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'Show More',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF8C5E26),
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        ..._buildRatingStars(
                          widget.args.temple.rating?.toDouble() ?? 0,
                        ),
                        SizedBox(width: 8),
                        Text(
                          '${widget.args.temple.rating}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          formatReviewCount(
                              widget.args.temple.rating?.toInt() ?? 0),
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: CustomSvgIcons(
                            icon: SvgIcons.shareIcon,
                            height: 15,
                            width: 15,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Card(
                margin: const EdgeInsets.all(12),
                elevation: 4,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: SizedBox(
                  width: double.maxFinite,
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Donation',
                          style: style.regular14lightGrey?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        10.hGap,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/0f/91/58/84/perth-hindu-temple.jpg?w=900&h=500&s=1',
                                width: 65,
                                height: 65,
                                fit: BoxFit.cover,
                              ),
                            ),
                            10.wGap,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Anna Danam', style: style.bold18),
                                10.hGap,
                                Text(
                                  'Minimum amount - ₹800',
                                  style: style.bold14,
                                ),
                              ],
                            ),
                          ],
                        ),
                        10.hGap,
                        Text.rich(
                          TextSpan(
                            text: 'Description:',
                            style: style.bold12,
                            children: [
                              TextSpan(
                                text:
                                    ' The meenakshi temple complex is literally a city - one of the largest of its kind in india and undoubtly one of the oldest too.',
                                style: style.regular12,
                              ),
                            ],
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              20.hGap,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Text('Donate with Devotion', style: style.regular18),
                  ),
                  10.hGap,
                  Row(
                    children: [
                      10.wGap,
                      Expanded(
                        child: CustomTextFormField(
                          hintText: 'Amount',
                          hintStyle: style.regularGrey14,
                          textEditingController: TextEditingController(),
                        ),
                      ),
                      10.wGap,
                      GradientBorderContainer(
                        padding: EdgeInsets.all(5),
                        width: 120,
                        gradientColors: [
                          Color(0xFFFFEAAE),
                          Color(0xFFCD9738),
                        ],
                        child: Text('Add'),
                      ),
                      10.wGap,
                    ],
                  ),
                ],
              ),
              20.hGap,
            ],
          ),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Divider(
            color: theme.disabledColor,
          ),
          Row(
            children: [
              // Visibility(
              //   visible: selectedSevaList.isNotEmpty,
              //   child: GestureDetector(
              //     onTap: _showSelectedSevas,
              //     child: Padding(
              //       padding: const EdgeInsets.all(8),
              //       child: Row(
              //         children: [
              //           Column(
              //             children: [
              //               Text(
              //                 '₹$totalAmount',
              //                 style: style.bold14,
              //               ),
              //               5.hGap,
              //               Text(
              //                 '${selectedSevaList.length} Items',
              //                 style: style.regular12,
              //               ),
              //             ],
              //           ),
              //           10.wGap,
              //           Icon(
              //             CupertinoIcons.chevron_up,
              //             color: theme.disabledColor,
              //           ),
              //         ],
              //       ),
              //     ),
              //   ),
              // ),
              Expanded(
                child: Container(
                  height: 70,
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CommonElevatedButton(
                    label: 'Proceed',
                    isDisable: false,
                    onPressed: () {
                      // context.push(
                      //   Routes.newDetailsScreen,
                      //   extra: NewDetailsScreenArgs(
                      //     temple: widget.sevaArgs.temple,
                      //     itemType: widget.sevaArgs.itemType,
                      //     itemId: widget.sevaArgs.itemId,
                      //     totalAmount: totalAmount,
                      //     selectedDate: _selectedDate,
                      //     selectedSevas: selectedSevaList,
                      //   ),
                      // );
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildRatingStars(double rating) {
    List<Widget> stars = [];
    int fullStars = rating.toInt();
    double partialStar = rating - fullStars;

    for (int i = 0; i < fullStars; i++) {
      stars.add(Icon(Icons.star, color: Colors.amber, size: 20));
    }

    if (partialStar > 0) {
      stars.add(Icon(Icons.star_half, color: Colors.amber, size: 20));
    }

    for (int i = fullStars + (partialStar > 0 ? 1 : 0); i < 5; i++) {
      stars.add(Icon(Icons.star_border, color: Colors.amber, size: 20));
    }

    return stars;
  }

  String formatReviewCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k Reviews';
    } else {
      return '$count Reviews';
    }
  }
}
