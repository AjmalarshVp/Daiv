import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';

// import 'package:daiv/module/favourites/presentation/widgets/gradientborder_widget.dart';
import 'package:daiv/module/favourites/presentation/widgets/productitem_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/divine_widget.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/args/donation_temple_screen_args.dart';
import 'package:daiv/module/seva/data/args/new_details_screen_args.dart';
import 'package:daiv/module/seva/data/models/temple_with_donations_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_details_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_widgets.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_field.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../utils/common_widgets/custom_border_widget.dart';

class DonationTempleScreen extends StatefulWidget {
  const DonationTempleScreen({super.key, required this.args});

  final DonationTempleScreenArgs args;

  @override
  State<DonationTempleScreen> createState() => _DonationTempleScreenState();
}

class _DonationTempleScreenState extends State<DonationTempleScreen> {
  late final SevaBloc _sevaBloc;
  TempleWithDonationsModel? donationsData;
  Donation? donation;
  final _amountController = TextEditingController();
  double totalAmount = 0;
  double minAmount = 0;

  @override
  void initState() {
    super.initState();
    _sevaBloc = SevaBloc(SevaRepositoryImpl())
      ..add(
        GetDonationByTempleEvent(
          templeId: widget.args.temple.templeId.toString(),
          item: widget.args.itemType,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return BlocProvider(
      create: (context) => _sevaBloc,
      child: BlocConsumer<SevaBloc, SevaState>(
        listener: (context, state) {
          if (state is TempleDonationDataLoadedState) {
            donationsData = state.data;
            for (var i in donationsData!.donations) {
              if (i.itemId.toString() == widget.args.itemId) {
                donation = i;
                minAmount = donation?.price?.toDouble() ?? 0;
                break;
              }
            }
          }
        },
        builder: (context, state) {
          return CustomScaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(title:widget.args.temple.templeName ?? ''),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TempleImage(
                      templeImages: [
                        widget.args.temple.templeThumbnailUrl ?? ''
                      ],
                    ),
                    10.hGap,
                    Padding(
                      padding: const EdgeInsets.all(16),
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
                        ],
                      ),
                    ),
                    if (donation != null)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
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
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      appLocalization.donation,
                                      style: style.regular14lightGrey?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    10.hGap,
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: Image.network(
                                            donation?.thumbnailUrl ?? '',
                                            width: 65,
                                            height: 65,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        10.wGap,
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(donation?.itemName ?? '',
                                                style: style.bold18),
                                            10.hGap,
                                            Text(
                                              // 'Minimum amount - ₹${donation?.price}',
                                              appLocalization.minimumAmountDonation(donation?.price?.toString() ?? '', ),
                                              style: style.bold14,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    10.hGap,
                                    Text.rich(
                                      TextSpan(
                                        text: appLocalization.description,
                                        style: style.bold12,
                                        children: [
                                          TextSpan(
                                            text: ' ${donation?.description}',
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
                                child: Text(
                                  appLocalization.donateWithDevotion,
                                    style: style.regular18),
                              ),
                              10.hGap,
                              Row(
                                children: [
                                  10.wGap,
                                  Expanded(
                                    child: CustomTextFormField(
                                      hintText:appLocalization.amount,
                                      hintStyle: style.regularGrey14,
                                      textEditingController: _amountController,
                                      textInputType: TextInputType.number,
                                    ),
                                  ),
                                  10.wGap,
                                  GestureDetector(
                                    onTap: () {
                                      if (_amountController.text.isNotEmpty) {
                                        final amount = double.tryParse(
                                                _amountController.text
                                                    .trim()) ??
                                            0;
                                        if (amount >= minAmount) {
                                          setState(() {
                                            totalAmount = amount;
                                          });
                                        } else {
                                          CustomSnackBar(
                                            context: context,
                                            message:
                                          appLocalization.minimumAmountDonation(minAmount.toString(), ),

                                      ).showError();
                                        }
                                      }
                                    },
                                    child: GradientBorderContainer(
                                      padding: EdgeInsets.all(5),
                                      width: 120,
                                      gradientColors: [
                                        Color(0xFFFFEAAE),
                                        Color(0xFFCD9738),
                                      ],
                                      child: Text(
                                          appLocalization.add,
                                      ),
                                    ),
                                  ),
                                  10.wGap,
                                ],
                              ),
                            ],
                          ),
                        ],
                      )
                    else
                      const Center(child: CircularProgressIndicator()),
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
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: CommonElevatedButton(
                          label:appLocalization.proceed,
                          isDisable: !(totalAmount >= minAmount),
                          onPressed: () {
                            context.push(
                              Routes.newDetailsScreen,
                              extra: NewDetailsScreenArgs(
                                temple: widget.args.temple,
                                itemType: widget.args.itemType,
                                itemId: widget.args.itemId,
                                totalAmount: totalAmount,
                                orderType: OrderType.donation,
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

  String formatReviewCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k Reviews';
    } else {
      return '$count Reviews';
    }
  }
}
