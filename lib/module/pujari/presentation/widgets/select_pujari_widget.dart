import 'package:daiv/module/pujari/data/model/filtered_pujari_model.dart';
import 'package:daiv/module/pujari/presentation/arguments/my_cart_pujari_args.dart';
import 'package:daiv/module/pujari/presentation/arguments/select_pujari_args.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/dummy.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:daiv/module/pujari/presentation/screens/pujari_profile_screen.dart';
import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../store_module/presentation/widget/similar_product_widget.dart';
import '../../data/model/booking_model.dart';
import '../../domain/pujari_repo_impl.dart';
import '../bloc/pujari_bloc.dart';
import 'choose_preferance_widget.dart';

class SelectPujariWidget extends StatefulWidget {
  final String imagePath;
  final String experiance;
  final String categoryText;
  final String productName;
  final String place;
  final PujariContent pujariContent;
  final int purohitId;
  final int subCategoryId;
  final String dateTime;
  final String mode;
  final PujariBloc bloc;

  const SelectPujariWidget({
    required this.imagePath,
    required this.categoryText,
    required this.productName,
    required this.experiance,
    required this.place,
    required this.pujariContent,
    required this.purohitId,
    required this.subCategoryId,
    required this.dateTime,
    required this.mode,
    required this.bloc,
    super.key,
  });

  @override
  _SelectPujariWidgetState createState() => _SelectPujariWidgetState();
}

class _SelectPujariWidgetState extends State<SelectPujariWidget> {
  String selectedPreference = "";
  String selectedPrize = '0';
  late PujariBloc _bloc;
  String isoDateTime = "";

  @override
  void initState() {
    _bloc = PujariBloc(PujariRepoImpl());
    super.initState();
    DateFormat inputFormat = DateFormat("dd/MM/yyyy - hh:mm a");

    DateTime localTime = inputFormat.parse(widget.dateTime);

    DateTime utcTime = localTime.toUtc();
    isoDateTime = utcTime.toIso8601String();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _bloc,
      child: BlocListener<PujariBloc, PujariState>(
        listener: (context, state) {
          if (state is GetCartItemsCart) {
            context.push(
              Routes.myCartPujariScreen,
              extra: MyCartPujariArgs(
                imagepath: widget.imagePath,
                pujariName: widget.productName,
                selectedPrize: selectedPrize,
                selectedPreference: selectedPreference,
                getPujariCart: state.data,
                dateTime: isoDateTime,
              ),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: ExpandableNotifier(
              child: Card(
            clipBehavior: Clip.antiAlias,
            child: ScrollOnExpand(
              scrollOnExpand: true,
              scrollOnCollapse: false,
              child: ExpandablePanel(
                theme: const ExpandableThemeData(
                  headerAlignment: ExpandablePanelHeaderAlignment.top,
                  tapBodyToCollapse: false,
                  hasIcon: false,
                  iconSize: 40,
                  iconPadding: EdgeInsets.zero,
                  alignment: Alignment.bottomCenter,
                  // tapBodyToExpand: false,
                  // tapHeaderToExpand: tr
                ),
                header: Stack(
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          10.wGap,
                          CircleAvatar(
                            radius: 40,
                            backgroundColor: Colors.grey[200],
                            child: ClipOval(
                              child: Image.network(
                                widget.imagePath,
                                fit: BoxFit.cover,
                                width: 80,
                                height: 80,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.error,
                                    // or a placeholder image/icon
                                    color: Colors.red,
                                    size: 40,
                                  );
                                },
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return const SizedBox(
                                    width: 40,
                                    height: 40,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  );
                                },
                              ),
                            ),
                          ),

                          // CircleAvatar(
                          //   radius: 40,
                          //   backgroundImage: NetworkImage(
                          //     widget.imagePath,
                          //   ),
                          // ),
                          20.wGap,
                          GestureDetector(
                            onTap: () {},
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 8),
                                Text(
                                  widget.productName,
                                  style: const TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                    fontFamily: 'CabinetGrotesk',
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  "Experience :${widget.experiance}",
                                  style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: 'Manrope',
                                      overflow: TextOverflow.ellipsis),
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
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: 'Manrope',
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),

                                // const SizedBox(height: 4),
                                // Row(
                                //   mainAxisAlignment: MainAxisAlignment.start,
                                //   children: [
                                //     SvgPicture.asset(
                                //       SvgIcons.starIcon,
                                //       height: 16,
                                //       width: 16,
                                //       fit: BoxFit.cover,
                                //     ),
                                //     const SizedBox(
                                //       width: 2,
                                //     ),
                                //     Text(
                                //       widget.categoryText,
                                //       style: const TextStyle(
                                //         fontSize: 12,
                                //         color: Colors.grey,
                                //         fontFamily: 'Manrope',
                                //       ),
                                //     ),
                                //   ],
                                // ),
                                7.hGap,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CommonElevatedButton(
                                      label: "Book Now",
                                      height: 35,
                                      width: 120,
                                      onPressed: () {
                                        showCustomBottomSheet(
                                          context: context,
                                          // withoutSamagiri: widget
                                          //     .pujariContent.withoutSamagriPrice,
                                          // withSamagiri:
                                          //     widget.pujariContent.withSamagriPrice,
                                        );
                                      },
                                    ),
                                    70.wGap,
                                  ],
                                ),
                                20.hGap,
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      right: 10,
                      top: 20,
                      child: ExpandableIcon(
                        theme: const ExpandableThemeData(
                          expandIcon: Icons.keyboard_arrow_down,
                          collapseIcon: Icons.keyboard_arrow_up,
                          iconColor: Colors.black87,
                          iconSize: 28.0,
                          iconRotationAngle: math.pi / 2,
                          iconPadding: EdgeInsets.only(right: 5),
                          hasIcon: true,
                          tapHeaderToExpand: true,
                          tapBodyToExpand: true,
                        ),
                      ),
                    ),
                    Positioned(
                        right: 15,
                        bottom: 20,
                        child: CustomSvgIcons(
                          icon: SvgIcons.favIcon,
                          onTap: () {},
                        ))
                  ],
                ),
                collapsed: const SizedBox(),
                expanded: PujariProfileScreen(
                  args: SelectPujariArgs(
                    pujariName: widget.productName,
                    experiance: widget.experiance,
                    place: widget.place,
                    ratings: widget.categoryText,
                    imagepath: widget.imagePath,
                    pujariContent: widget.pujariContent,
                  ),
                ),
                builder: (_, collapsed, expanded) {
                  return Padding(
                    padding:
                        const EdgeInsets.only(left: 0, right: 0, bottom: 0),
                    child: Expandable(
                      collapsed: collapsed,
                      expanded: expanded,
                      theme: const ExpandableThemeData(crossFadePoint: 0),
                    ),
                  );
                },
              ),
            ),
          )),
        ),
      ),
    );
  }

  void showCustomBottomSheet({
    required BuildContext context,
    // String? withSamagiri,
    // String? withoutSamagiri,
  }) {
    showModalBottomSheet(
      context: context,
      showDragHandle: false,
      isDismissible: false,
      builder: (ctx) => CustomBottomSheetContent(
        height: 300.h,
        outerPadding: EdgeInsets.zero,
        widget: StatefulBuilder(builder: (context, StateSetter setState) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              20.hGap,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      'Choose Preferance',
                      style: TextStyle(
                        fontFamily: 'CabinetGrotesk',
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: CustomSvgIcons(
                      icon: SvgIcons.closeIcon,
                      height: 15,
                      color: Colors.black,
                      onTap: () => context.pop(),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  if (widget.pujariContent.withSamagriPrice != null)
                    CreatePreferWidget(
                      prize: widget.pujariContent.withSamagriPrice.toString(),
                      name: "With Samagiri",
                      isSelected: selectedPreference == "WITH_SAMAGRI",
                      onSelected: () {
                        setState(() {
                          selectedPreference = "WITH_SAMAGRI";
                          // selectedPrize = widget.pujariContent.withSamagriPrice!;
                        });
                      },
                      isDisable: false,
                    ),
                  if (widget.pujariContent.withoutSamagriPrice != null)
                    CreatePreferWidget(
                      prize:
                          widget.pujariContent.withoutSamagriPrice.toString(),
                      name: "With Out Samagri",
                      isSelected: selectedPreference == "WITHOUT_SAMAGRI",
                      onSelected: () {
                        setState(() {
                          selectedPreference = "WITHOUT_SAMAGRI";
                          // selectedPrize = widget.pujariContent.withSamagriPrice!;
                        });
                      },
                      isDisable: false,
                    ),
                  // Align(
                  //   child: Wrap(
                  //     alignment: WrapAlignment.start,
                  //     spacing: 18,
                  //     runSpacing: 10,
                  //     children: dynamicItems.map((item) {
                  //       return  Padding(
                  //         padding: const EdgeInsets.only(bottom: 1.0, top: 1.0),
                  //         // Vertical padding
                  //         child: CreatePreferWidget(
                  //           prize: item['prize'] ?? '0',
                  //           name: item['name'] ?? '',
                  //           isSelected: selectedPreference == item['name'],
                  //           onSelected: () {
                  //             setState(() {
                  //               selectedPreference = item['name']!;
                  //               selectedPrize = item['prize']!;
                  //             });
                  //           },
                  //           isDisable: false,
                  //         ),
                  //       );
                  //     }).toList(),
                  //   ),
                  // ),
                ],
              ),
              const SizedBox(height: 4),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width - 50.w,
                    height: 55,
                    child: CommonElevatedButton(
                      onPressed: () {
                        _bloc.add(AddToPujariCart(
                            requestModel: BookingRequest(
                                purohitId: widget.purohitId,
                                subCategoryId: widget.subCategoryId,
                                samagriStatus: selectedPreference,
                                dateTime: isoDateTime,
                                availabilityMode: widget.mode)));
                        // context.pop();
                        // context.push(
                        //   Routes.myCartPujariScreen,
                        //   extra: MyCartPujariArgs(
                        //     imagepath: widget.imagePath,
                        //     pujariName: widget.productName,
                        //     selectedPrize: selectedPrize,
                        //     selectedPreference: selectedPreference,
                        //   ),
                        // );
                      },
                      label: 'Book',
                    ),
                  ),
                ],
              )
            ],
          );
        }),
      ),
    );
  }
}
