import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/args/new_details_screen_args.dart';
import 'package:daiv/module/seva/data/args/prasadham_temple_screen_args.dart';
import 'package:daiv/module/seva/data/models/temple_with_prasadhams_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_details_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_widgets.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_field.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:daiv/module/seva/data/models/seva_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../utils/common_widgets/custom_border_widget.dart';

class PrasadhamTempleScreen extends StatefulWidget {
  const PrasadhamTempleScreen({super.key, required this.args});

  final PrasadhamTempleScreenArgs args;

  @override
  State<PrasadhamTempleScreen> createState() => _PrasadhamTempleScreenState();
}

class _PrasadhamTempleScreenState extends State<PrasadhamTempleScreen> {
  TempleWithPrasadhamsModel? templePrasadhamsModel;
  Prasadham? prasadham;
  int quantity = 1;
  num prasadhamPrice = 0;

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return BlocProvider(
      create: (context) => SevaBloc(SevaRepositoryImpl())
        ..add(
          GetPrasadhamByTempleEvent(
            item: widget.args.itemType,
            templeId: widget.args.temple.templeId.toString(),
          ),
        ),
      child: BlocConsumer<SevaBloc, SevaState>(
        listener: (context, state) {
          if (state is TemplePrasadhamDataLoadedState) {
            templePrasadhamsModel = state.prasadhams;
            for (var i in templePrasadhamsModel!.prasadhams) {
              if (i.itemId.toString() == widget.args.itemId) {
                prasadham = i;
                prasadhamPrice = prasadham?.price ?? 0;
                break;
              }
            }
          }
        },
        builder: (context, state) {
          return CustomScaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(title: widget.args.temple.templeName ?? ''),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    TempleImage(
                      templeImages: [
                        widget.args.temple.templeThumbnailUrl ?? ''
                      ],
                    ),
                    10.hGap,
                    Padding(
                      padding: const EdgeInsets.all(16.0),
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
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 10),
                              CustomButton(
                                label: appLocalization.join,
                                textColor: Colors.black,
                                bgColor: Colors.white,
                                onPressed: () {},
                               )
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.args.temple.mainDeityName ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            widget.args.temple.address ?? '',
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 2),
                          GestureDetector(
                            onTap: () {
                              // context.push(Routes.sevaSeeMoreScreen);
                            },
                            child:  Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                               appLocalization.showMore,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF8C5E26),
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              ..._buildRatingStars(
                                widget.args.temple.rating?.toDouble() ?? 0,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${widget.args.temple.rating}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                formatReviewCount(
                                    widget.args.temple.rating?.toInt() ?? 0),
                                style: const TextStyle(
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
                          15.hGap,
                          Text(
                             appLocalization.checkDelivery,
                              style: style.regular18),
                          8.hGap,
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextFormField(
                                  hintText: appLocalization.enterPincode,
                                  height: 50,
                                  textEditingController:
                                      TextEditingController(),
                                ),
                              ),
                              10.wGap,
                              CustomButton(
                                label: appLocalization.check,
                                textColor: Colors.black,
                                bgColor: Colors.white,
                                onPressed: () {},
                              ),
                            ],
                          ),
                          10.hGap,
                          Row(
                            children: [
                              CustomSvgIcons(icon: SvgIcons.box),
                              10.wGap,
                              Text(
                               appLocalization.expectedDeliveryIn7to8Days,
                                style: style.regular14lightGrey?.copyWith(
                                  color: const Color(0xFF67687C),
                                ),
                              ),
                            ],
                          ),
                          15.hGap,
                          if (templePrasadhamsModel != null)
                            if (prasadham != null)
                              Card(
                                elevation: 4,
                                color: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: SizedBox(
                                  width: double.maxFinite,
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          appLocalization.prasadham,
                                          style: style.regular14lightGrey
                                              ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        10.hGap,
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: Image.network(
                                            prasadham!.thumbnailUrl ?? '',
                                            width: 65,
                                            height: 65,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        10.hGap,
                                        Text(
                                          '${prasadham!.itemName}',
                                          style: style.bold14,
                                        ),
                                        10.hGap,
                                        Text.rich(
                                          TextSpan(
                                            text:
                                          appLocalization.description,
                                            style: style.bold12,
                                            children: [
                                              TextSpan(
                                                text:
                                                    '${prasadham!.description}',
                                                style: style.regular12,
                                              )
                                            ],
                                          ),
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        10.hGap,
                                        const Row(
                                          children: [
                                            GradientBorderContainer(
                                              width: 100,
                                              padding: EdgeInsets.all(5),
                                              gradientColors: [
                                                Color(0xFFF2CF66),
                                                Color(0xFFCD9738),
                                              ],
                                              child: Text(
                                                '500 grams',
                                              ),
                                            ),
                                          ],
                                        ),
                                        20.hGap,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                GestureDetector(
                                                  onTap: _removeQuantity,
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color:
                                                            theme.disabledColor,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                    ),
                                                    padding:
                                                        const EdgeInsets.all(3),
                                                    child: const Icon(
                                                        Icons.remove),
                                                  ),
                                                ),
                                                10.wGap,
                                                Text(
                                                  '$quantity',
                                                  style: style.bold14,
                                                ),
                                                10.wGap,
                                                GestureDetector(
                                                  onTap: _addQuantity,
                                                  child:
                                                      const GradientBorderContainer(
                                                    borderRadius: 8,
                                                    gradientColors: [
                                                      Color(0xFFFFEAAE),
                                                      Color(0xFFCD9738),
                                                    ],
                                                    padding: EdgeInsets.all(3),
                                                    child: Icon(Icons.add),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              '₹$prasadhamPrice',
                                              style: style.bold16,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            else
                              const Center(child: CircularProgressIndicator()),
                        ],
                      ),
                    ),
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
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: CommonElevatedButton(
                          label:appLocalization.proceed,
                          onPressed: () {
                            context.push(
                              Routes.newDetailsScreen,
                              extra: NewDetailsScreenArgs(
                                temple: widget.args.temple,
                                itemType: widget.args.itemType,
                                itemId: widget.args.itemId,
                                totalAmount: prasadhamPrice.toDouble(),
                                orderType: OrderType.prasadham,
                                quantity: quantity,
                                prasadhamName: prasadham?.itemName ?? '',
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String formatReviewCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k Reviews';
    } else {
      return '$count Reviews';
    }
  }

  List<Widget> _buildRatingStars(double rating) {
    List<Widget> stars = [];
    int fullStars = rating.toInt();
    double partialStar = rating - fullStars;

    for (int i = 0; i < fullStars; i++) {
      stars.add(const Icon(Icons.star, color: Colors.amber, size: 20));
    }

    if (partialStar > 0) {
      stars.add(const Icon(Icons.star_half, color: Colors.amber, size: 20));
    }

    for (int i = fullStars + (partialStar > 0 ? 1 : 0); i < 5; i++) {
      stars.add(const Icon(Icons.star_border, color: Colors.amber, size: 20));
    }

    return stars;
  }

  void _removeQuantity() {
    if (quantity > 1) {
      setState(() {
        quantity--;
        prasadhamPrice -= prasadham!.price!;
      });
    } else {
      setState(() {
        quantity = 1;
        prasadhamPrice = prasadham!.price!;
      });
    }
  }

  void _addQuantity() {
    setState(() {
      quantity++;
      prasadhamPrice += prasadham!.price!;
    });
  }
}
