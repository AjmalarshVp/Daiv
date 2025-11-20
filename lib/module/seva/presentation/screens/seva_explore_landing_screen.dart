import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/community_screen/domain/community_repository_impl.dart';
import 'package:daiv/module/favourites/presentation/widgets/productitem_widget.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/args/details_args_screen.dart';
import 'package:daiv/module/seva/data/models/explore_temple_data_with_all_item_model.dart'
    as temple;
import 'package:daiv/module/seva/data/models/explore_temple_data_with_all_item_model.dart';
import 'package:daiv/module/seva/data/models/explore_temple_model.dart' as temp;
import 'package:daiv/module/seva/data/models/explore_temple_model.dart';
import 'package:daiv/module/seva/data/models/temple_with_sevas_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/args/time_slot_args.dart';
import 'package:daiv/module/seva/presentation/widgets/donation_items_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_calender_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_widgets.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_border_widget.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:daiv/module/community_screen/presentation/bloc/community_bloc.dart';
import 'package:daiv/module/seva/presentation/widgets/single_explore_temple_screen_shimmer.dart';

class SingleExploreTempleScreen extends StatefulWidget {
  const SingleExploreTempleScreen({super.key, required this.temple});

  final temp.SevaContent temple;

  @override
  State<SingleExploreTempleScreen> createState() =>
      _SingleExploreTempleScreenState();
}

class _SingleExploreTempleScreenState extends State<SingleExploreTempleScreen>
    with SingleTickerProviderStateMixin {
  int allTotalAmount = 0;
  bool isLoading = false;
  List<SevaContent> exploreCommList = [];
  List<String> templeImages = [];
  late TabController _tabController;
  final DateTime _selectedDate = DateTime.now();
  String selectedSlot = '4pm - 6pm';
  num donationAmount = 0.0;
  int donationId = 0;

  void toggleSeva(Seva seva) {
    setState(() {
      final exists = AllData.sevas.any((s) => s.itemName == seva.itemName);

      if (exists) {
        AllData.sevas.removeWhere((s) => s.itemName == seva.itemName);
      } else {
        AllData.sevas.add(seva);
      }

      calculateTotalAmount();
    });
  }

  void calculateTotalAmount() {
    allTotalAmount = 0;
    for (var i in AllData.sevas) {
      allTotalAmount += i.price?.toInt() ?? 0;
    }
    for (var i in AllData.donations) {
      print("...donation......${i.price}");
      donationAmount = i.price ?? 0;
      donationId = i.itemId?.toInt() ?? 0;
      allTotalAmount += i.price?.toInt() ?? 0;
    }
    for (var i in AllData.prasadhams) {
      allTotalAmount += i.price.toInt();
    }
    print('total amount $allTotalAmount');
  }

  late final SevaBloc _sevaBloc;
  temple.ExploreTempleDataWithAllItems? templeData;
  bool isJoined = false;
  bool canShare = true;

  @override
  void initState() {
    super.initState();

    _sevaBloc = SevaBloc(SevaRepositoryImpl())
      ..add(
        GetAllTempleItemsByTempleIdEvent(
          widget.temple.templeId.toString(),
        ),
      );
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      // Avoid setState when widget is disposed
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  _openApp({String? mail, String? number}) async {
    // Android and iOS
    String uri = '';
    if (mail != null) {
      uri = 'mailto:$mail?subject=Request For Seva';
    } else if (number != null) {
      uri = 'tel:$number';
    }
    if (await canLaunchUrl(Uri.parse(uri))) {
      await launchUrl(Uri.parse(uri));
    } else {
      throw 'Could not launch $uri';
    }
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    bool isExpanded = false;
    return BlocProvider(
      create: (context) => _sevaBloc,
      child: CustomScaffold(
        appBar: CustomAppBar(
          title: widget.temple.templeName ?? '',
          titleStyle: style.bold16?.copyWith(
            fontFamily: "CabinetGrotesk",
            fontWeight: FontWeight.w500,
            fontSize: 19,
          ),
          searchIcon: false,
          notificationIcon: false,
          favIcon: true,
        ),
        body: SafeArea(
          child: BlocConsumer<SevaBloc, SevaState>(
            listener: (context, state) {
              if (state is SevaLoadingState) {
                isLoading = true;
              }
              if (state is TempleWithAllItemsFetchedState) {
                templeData = state.data;
                isJoined = templeData?.joined ?? false;
                templeImages.addAll(templeData?.deityPhotoUrls ?? []);
                templeImages.addAll(templeData?.templeExteriorImagesUrls ?? []);
                templeImages.addAll(templeData?.templeInteriorImagesUrls ?? []);
                isLoading = false;
                if (templeData != null && templeData!.sevas!.isNotEmpty) {
                  AllData.sevas = templeData!.sevas!
                      .where((d) => d.bookingDate != null)
                      .map((d) => Seva(
                            itemId: d.itemId,
                            itemName: d.itemName,
                            description: d.description,
                            price: d.price,
                            thumbnailUrl: d.thumbnailUrl,
                            itemType: d.itemType,
                          ))
                      .toList();
                  calculateTotalAmount();
                }

                // setState(() {
                //   final existing = AllData.sevas
                //       .indexWhere((s) => s.itemName == seva.itemName);
                //
                //   if (existing != -1) {
                //     AllData.sevas.removeAt(existing);
                //   } else {
                //     AllData.sevas.add(seva);
                //   }
                //   allTotalAmount = 0;
                //   calculateTotalAmount();
                // });
              }
            },
            builder: (context, state) {
              if (isLoading || state is SevaLoadingState) {
                return const SingleTempleShimmer();
              }
              final appLocalization = AppLocalizations.of(context)!;
              return SingleChildScrollView(
                child: Column(
                  children: [
                    TempleImage(
                      templeImages: templeImages,
                    ),
                    const SizedBox(height: 8),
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
                                  widget.temple.templeName ?? '',
                                  style: style.bold16?.copyWith(
                                    fontFamily: "CabinetGrotesk",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 22,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          10.hGap,
                          BlocProvider(
                            create: (context) =>
                                CommunityBloc(CommunityRepositoryImpl()),
                            child: BlocBuilder<CommunityBloc, CommunityState>(
                              builder: (context, state) {
                                return Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: GradientButton(
                                            buttonText: isJoined
                                                ? appLocalizations.leave
                                                : appLocalizations.join,
                                            // 'join community',
                                            onPressed: () => {
                                                  if (isJoined)
                                                    {
                                                      context
                                                          .read<CommunityBloc>()
                                                          .add(
                                                            JoinCommunityEvent(
                                                                templeData!
                                                                    .templeId
                                                                    .toString()),
                                                          ),
                                                      setState(() {
                                                        isJoined = false;
                                                      })
                                                    }
                                                  else
                                                    {
                                                      context
                                                          .read<CommunityBloc>()
                                                          .add(
                                                            JoinCommunityEvent(
                                                                templeData!
                                                                    .templeId
                                                                    .toString()),
                                                          ),
                                                      setState(() {
                                                        isJoined = true;
                                                      })
                                                    }
                                                })),
                                    GestureDetector(
                                      onTap: () async {
                                        ShareResult result;
                                        if (canShare) {
                                          canShare = false;
                                          result = await Share.share(
                                              appLocalizations.templeShare(
                                                  widget.temple.templeName ??
                                                      ''));

                                          if (result.status ==
                                                  ShareResultStatus.dismissed ||
                                              result.status ==
                                                  ShareResultStatus.success) {
                                            canShare = true;
                                          }
                                        }
                                      },
                                      child: CustomSvgIcons(
                                        icon: SvgIcons.shareIcon,
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                          16.hGap,
                          Row(
                            children: [
                              CustomSvgIcons(icon: SvgIcons.location_icon),
                              12.wGap,
                              Expanded(
                                child: Row(
                                  children: [
                                    Text(
                                      widget.temple.address ?? '',
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF8C5E26),
                                        decoration: TextDecoration.underline,
                                        decorationColor: Color(0xFF8C5E26),
                                      ),
                                    ),
                                    3.wGap,
                                    Text(
                                      widget.temple.city ?? '',
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF8C5E26),
                                        decoration: TextDecoration.underline,
                                        decorationColor: Color(0xFF8C5E26),
                                      ),
                                    ),
                                    3.wGap,
                                    // Text(
                                    //   widget.temple.state ?? '',
                                    //   maxLines: 3,
                                    //   overflow: TextOverflow.ellipsis,
                                    //   style: const TextStyle(
                                    //     fontSize: 13,
                                    //     fontWeight: FontWeight.bold,
                                    //     color: Color(0xFF8C5E26),
                                    //     decoration: TextDecoration.underline,
                                    //     decorationColor: Color(0xFF8C5E26),
                                    //   ),
                                    // ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            templeData?.templeHistory ??
                                appLocalizations.noHistoryAvailable,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black87,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              context.push(
                                Routes.seeMoreTempleScreenCommunity,
                                extra: templeData?.templeId?.toString(),
                              );
                            },
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                appLocalizations.showMore,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF8C5E26),
                                  decoration: TextDecoration.underline,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const SizedBox(height: 4),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 16.0, right: 16.0),
                      child: Center(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                left: 8.0, right: 8.0, top: 4.0, bottom: 4.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      _tabController.animateTo(
                                        0,
                                        duration:
                                            const Duration(milliseconds: 200),
                                        curve: Curves.easeInOut,
                                      );
                                    },
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        foregroundColor:
                                            _tabController.index == 0
                                                ? Colors.white
                                                : Colors.black,
                                        backgroundColor:
                                            _tabController.index == 0
                                                ? Colors.white
                                                : Colors.transparent,
                                        elevation:
                                            _tabController.index == 0 ? 5 : 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        side: BorderSide(
                                          color: _tabController.index == 0
                                              ? Colors.white
                                              : Colors.transparent,
                                        ),
                                      ),
                                      onPressed: () {
                                        _tabController.animateTo(0);
                                      },
                                      child: TextWidget(
                                        textContent: 'Seva',
                                        tStyle: style.bold14!.copyWith(
                                          color: _tabController.index == 0
                                              ? theme.primaryColor
                                              : theme.disabledColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                20.wGap,
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      _tabController.animateTo(1);
                                    },
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        foregroundColor:
                                            _tabController.index == 1
                                                ? Colors.white
                                                : Colors.black,
                                        backgroundColor:
                                            _tabController.index == 1
                                                ? Colors.white
                                                : Colors.transparent,
                                        elevation:
                                            _tabController.index == 1 ? 5 : 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        side: BorderSide(
                                          color: _tabController.index == 1
                                              ? Colors.white
                                              : Colors.transparent,
                                        ),
                                      ),
                                      onPressed: () {
                                        _tabController.animateTo(1);
                                      },
                                      child: TextWidget(
                                        textContent: 'Donation',
                                        tStyle: style.bold14!.copyWith(
                                          color: _tabController.index == 1
                                              ? theme.primaryColor
                                              : theme.disabledColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    // if (templeData != null)
                    //   if (templeData!.sevas.isNotEmpty)
                    if (_tabController.index == 0)
                      SevaWidget(
                        seva: templeData?.sevas ?? [],
                        toggleSeva: (seva) {
                          print("........toggleSeva");
                          setState(() {
                            final existing = AllData.sevas
                                .indexWhere((s) => s.itemName == seva.itemName);

                            if (existing != -1) {
                              AllData.sevas.removeAt(existing);
                            }
                            allTotalAmount = 0;
                            calculateTotalAmount();
                          });
                        },
                        allTotalAmount: allTotalAmount,
                        selectedSlot: selectedSlot,
                        templeData: widget.temple,
                        sevaBloc: _sevaBloc,
                        cartId: templeData?.cartId ?? 0,
                      ),

                    if (_tabController.index == 1)
                      DonationWidget(
                        donations: templeData?.donations ?? [],
                        onDonationAdd: (seva) {
                          print(".........clicked...........existing....");
                          setState(() {
                            final existingIndex = AllData.donations
                                .indexWhere((s) => s.itemId == seva.itemId);

                            print(".......existing.....$existingIndex");
                            if (existingIndex != -1) {
                              final existingSeva =
                                  AllData.donations[existingIndex];

                              if (existingSeva.price == seva.price) {
                                return;
                              } else {
                                AllData.donations[existingIndex] = seva;
                              }
                            } else {
                              AllData.donations.add(seva);
                            }

                            allTotalAmount = 0;
                            calculateTotalAmount();
                          });
                        },
                        onDonationRemove: (itemId) {
                          setState(() {
                            AllData.donations
                                .removeWhere((s) => s.itemId == itemId);
                            allTotalAmount = 0;
                            calculateTotalAmount();
                          });
                        },
                        sevaBloc: _sevaBloc,
                      ),

                    // if (_tabController.index == 1)
                    //   DonationWidget(
                    //     donations: templeData?.donations ?? [],
                    //     onDonationAdd: (seva) {
                    //       setState(() {
                    //         final existingIndex = AllData.sevas
                    //             .indexWhere((s) => s.itemId == seva.itemId);
                    //
                    //         if (existingIndex != -1) {
                    //           final existingSeva = AllData.sevas[existingIndex];
                    //
                    //           if (existingSeva.price == seva.price) {
                    //             return;
                    //           } else {
                    //             AllData.sevas[existingIndex] = seva;
                    //           }
                    //         } else {
                    //           AllData.sevas.add(seva);
                    //         }
                    //         allTotalAmount = 0;
                    //         calculateTotalAmount();
                    //       });
                    //     },
                    //     sevaBloc: _sevaBloc,
                    //   ),
                  ],
                ),
              );
            },
          ),
        ),
        bottomNavigationBar: BlocBuilder<SevaBloc, SevaState>(
          builder: (context, state) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Divider(
                //   color: Theme.of(context).disabledColor,
                // ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: allTotalAmount == 0
                      ? CommonElevatedButton(
                          label: "PROCEED",
                          isDisable: true,
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Text(
                                  '₹$allTotalAmount',
                                  style: style.bold16?.copyWith(
                                    fontFamily: "CabinetGrotesk",
                                    fontWeight: FontWeight.w700,
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  '${AllData.sevas.length + AllData.donations.length} Item',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                            CustomSvgIcons(
                                icon: SvgIcons.dropdowncollapse,
                                width: 9.w,
                                height: 10.h,
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    builder: (BuildContext sheetContext) {
                                      return Container(
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.65,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(4.0),
                                          child: Column(
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 27,
                                                    left: 16,
                                                    right: 16),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    TextWidget(
                                                      textContent:
                                                          appLocalizations
                                                              .review,
                                                      tStyle: style.bold16!
                                                          .copyWith(
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                    CustomSvgIcons(
                                                      onTap: () {
                                                        Navigator.of(
                                                                sheetContext)
                                                            .pop();
                                                      },
                                                      icon: SvgIcons.closeIcon,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              20.hGap,
                                              Expanded(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 10, right: 10),
                                                  child: ListView.builder(
                                                    itemCount:
                                                        AllData.sevas.length,
                                                    itemBuilder:
                                                        (context, index) {
                                                      final seva =
                                                          AllData.sevas[index];
                                                      return DonationItemCard(
                                                        title: appLocalizations
                                                            .seva,
                                                        itemName:
                                                            seva.itemName ??
                                                                'Seva',
                                                        amount:
                                                            '₹ ${seva.price?.toString() ?? '0'}',
                                                        onAddMorePressed: () {
                                                          Navigator.of(context)
                                                              .pop();
                                                          _tabController
                                                              .animateTo(
                                                                  0); // Seva tab
                                                        },
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          right: 8, left: 8),
                                                  child: ListView.builder(
                                                    itemCount: AllData
                                                        .donations.length,
                                                    itemBuilder:
                                                        (context, index) {
                                                      final donation = AllData
                                                          .donations[index];
                                                      return DonationItemCard(
                                                        title: appLocalizations
                                                            .donation,
                                                        itemName:
                                                            donation.itemName ??
                                                                'Donation',
                                                        amount:
                                                            '₹ ${donation.price?.toString() ?? '0'}',
                                                        onAddMorePressed: () {
                                                          Navigator.of(context)
                                                              .pop();
                                                          _tabController
                                                              .animateTo(
                                                                  1); // Seva tab
                                                        },
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ),
                                              10.hGap,
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Column(
                                                      children: [
                                                        Text(
                                                          '₹$allTotalAmount',
                                                          style: style.bold16
                                                              ?.copyWith(
                                                            fontFamily:
                                                                "CabinetGrotesk",
                                                            fontWeight:
                                                                FontWeight.w700,
                                                            fontSize: 18,
                                                          ),
                                                        ),
                                                        Text(
                                                          '${AllData.sevas.length} Ite',
                                                          style:
                                                              const TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    // CustomSvgIcons(
                                                    //   icon:
                                                    //       SvgIcons.dropdowncollapse,
                                                    //   width: 9.w,
                                                    //   height: 6.h,
                                                    //   onTap: () {},
                                                    // ),
                                                    Container(
                                                      width: 224.w,
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 10,
                                                          horizontal: 5),
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12),
                                                      ),
                                                      child:
                                                          CommonElevatedButton(
                                                        label:
                                                            AppLocalizations.of(
                                                                    context)!
                                                                .proceed,
                                                        isDisable: false,
                                                        bgColor: null,
                                                        onPressed: () {
                                                          print(
                                                              ".....DonationAmounts.....$donationAmount");

                                                          // context.push(
                                                          //   Routes.sevaCheckout,
                                                          //   extra:
                                                          //       DetailsScreenArgs(
                                                          //     itemType: 'Seva',
                                                          //     itemId: '101',
                                                          //     totalAmount:
                                                          //         allTotalAmount,
                                                          //     selectedDay:
                                                          //         'monday',
                                                          //     selectedSlot:
                                                          //         selectedSlot,
                                                          //     sevas:
                                                          //         AllData.sevas,
                                                          //     addresses: [],
                                                          //     temple:
                                                          //         widget.temple,
                                                          //     selectedDate:
                                                          //         _selectedDate,
                                                          //   ),
                                                          // );
                                                        },
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                }),
                            Container(
                              width: 190.w,
                              height: 75.h,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 0, horizontal: 0),
                              decoration: BoxDecoration(
                                // color: Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: CommonElevatedButton(
                                label: AppLocalizations.of(context)!.proceed,
                                isDisable: AllData.sevas.isNotEmpty ||
                                        AllData.donations.isNotEmpty
                                    ? false
                                    : true,
                                bgColor: null,
                                onPressed: () {
                                  _sevaBloc.add(BookDonation(
                                      amount: donationAmount.toDouble(),
                                      donationId: donationId));
                                  context.push(Routes.sevaCheckout,
                                      extra: DetailsScreenArgs(
                                        itemType: 'Seva',
                                        itemId: templeData!.templeId.toString(),
                                        totalAmount: allTotalAmount,
                                        selectedDay: 'monday',
                                        selectedSlot: selectedSlot,
                                        sevas: AllData.sevas,
                                        addresses: [],
                                        temple: widget.temple,
                                        selectedDate: _selectedDate,
                                      ));
                                },
                              ),
                            ),
                          ],
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void showBottomSheet(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget(
                    textContent: appLocalization.contactUs,
                    tStyle: style.bold18!.copyWith(
                      color: Colors.black,
                    ),
                  ),
                  CustomSvgIcons(
                    icon: SvgIcons.cross,
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
              16.hGap,
              Container(
                width: 327.w,
                height: 136.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x29000000),
                      offset: Offset(0, 8),
                      blurRadius: 24,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          CustomSvgIcons(
                            icon: SvgIcons.mail_icon,
                            height: 24.h,
                            width: 24.w,
                          ),
                          8.wGap,
                          GestureDetector(
                            onTap: () => _openApp(mail: 'support@daiv.co.in'),
                            child: TextWidget(
                              textContent: 'support@daiv.co.in',
                              tStyle: style.bold12!.copyWith(
                                color: const Color(0xFFA06329),
                                decoration: TextDecoration.underline,
                                decorationColor: const Color(0xFFA06329),
                              ),
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              Clipboard.setData(const ClipboardData(
                                  text: 'support@daiv.co.in'));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(appLocalization
                                        .emailCopiedToClipBoard)),
                              );
                              Navigator.pop(context);
                            },
                            child: CustomSvgIcons(
                              icon: SvgIcons.copy_icon,
                              height: 24.h,
                              width: 24.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          CustomSvgIcons(
                            icon: SvgIcons.call_icon,
                            height: 24.h,
                            width: 24.w,
                          ),
                          8.wGap,
                          GestureDetector(
                            onTap: () => _openApp(number: '8951264763'),
                            child: TextWidget(
                              textContent: '+91 8951264763',
                              tStyle: style.bold12!.copyWith(
                                color: const Color(0xFFA06329),
                                decoration: TextDecoration.underline,
                                decorationColor: const Color(0xFFA06329),
                              ),
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              Clipboard.setData(
                                  const ClipboardData(text: '+91 8951264763'));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(
                                  appLocalization.textCopiedToClipboard,
                                )),
                              );
                              Navigator.pop(context);
                            },
                            child: CustomSvgIcons(
                              icon: SvgIcons.copy_icon,
                              height: 24.h,
                              width: 24.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String formatReviewCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k Reviews';
    } else {
      return '$count appLocalization.reviews';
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
}

class AllData {
  static final List<Seva> donations = [];
  static final List<PrasadhamTempModel> prasadhams = [];
  static late List<Seva> sevas = [];
}

class PrasadhamTempModel {
  final String name;
  final int quantitiy;
  final int price;

  PrasadhamTempModel(
      {required this.name, required this.quantitiy, required this.price});
}

class DonationWidget extends StatefulWidget {
  const DonationWidget({
    super.key,
    required this.onDonationAdd,
    required this.donations,
    required this.sevaBloc,
    required this.onDonationRemove,
    // required this.allData,
  });

  final void Function(Seva) onDonationAdd;
  final List<temple.Donation> donations;
  final SevaBloc sevaBloc;
  final void Function(int) onDonationRemove;

  // final AllData allData;

  @override
  State<DonationWidget> createState() => _DonationWidgetState();
}

class _DonationWidgetState extends State<DonationWidget> {
  int? selectedIndex;
  int? selectedAmount;
  int? lastTapTime;
  int? doubleTapCandidate;

  @override
  void initState() {
    super.initState();

    for (int i = 0; i < widget.donations.length; i++) {
      final donation = widget.donations[i];

      try {
        final match = AllData.donations.firstWhere(
          (seva) => seva.itemId == donation.itemId,
        );

        selectedIndex = i;
        final donationAmounts =
            (donation.amounts ?? []).map((e) => e.toInt()).toList();
        if (donationAmounts.contains(match.price?.toInt())) {
          selectedAmount = match.price?.toInt();
        } else {
          selectedAmount = null;
        }

        break;
      } catch (e) {}
    }
  }

  void onDonateTap(int index, int tappedAmount) {
    final now = DateTime.now().millisecondsSinceEpoch;

    final isDoubleTap = selectedIndex == index &&
        selectedAmount == tappedAmount &&
        doubleTapCandidate == index &&
        now - (lastTapTime ?? 0) < 500;

    final isSameTapAgain =
        selectedIndex == index && selectedAmount == tappedAmount;

    if (isDoubleTap || isSameTapAgain) {
      final itemId = widget.donations[index].itemId;

      widget.onDonationRemove(itemId ?? 0);
      setState(() {
        selectedIndex = null;
        selectedAmount = null;
      });
    } else {
      // Select new donation
      setState(() {
        selectedIndex = index;
        selectedAmount = tappedAmount;
        lastTapTime = now;
        doubleTapCandidate = index;
      });

      widget.onDonationAdd(
        Seva(
          itemType: '',
          itemId: widget.donations[index].itemId,
          thumbnailUrl: widget.donations[index].thumbnailUrl,
          price: tappedAmount,
          description: widget.donations[index].description,
          itemName: widget.donations[index].itemName,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: widget.donations.length,
        itemBuilder: (context, index) {
          final donation = widget.donations[index];
          final isSelected = selectedIndex == index;
          final isDisabled = selectedIndex != null && !isSelected;

          return Padding(
            padding: const EdgeInsets.all(6),
            child: Opacity(
              opacity: isDisabled ? 0.4 : 1.0,
              child: IgnorePointer(
                ignoring: isDisabled,
                child: Card(
                  elevation: isSelected ? 6 : 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: isSelected
                        ? const BorderSide(color: Colors.orange, width: 1.5)
                        : BorderSide.none,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(7),
                    child: DonationItem(
                      price: donation.price?.toInt() ?? 0,
                      imageUrl: donation.thumbnailUrl ?? '',
                      title: donation.itemName ?? "",
                      description: donation.description ?? "",
                      onDonateButtonClick: (amount) =>
                          onDonateTap(index, amount),
                      prices: (donation.amounts ?? [])
                          .map((e) => e.toInt())
                          .toList(),
                      selectedAmount:
                          selectedIndex == index ? selectedAmount : null,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class DonationItem extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String description;
  final void Function(int) onDonateButtonClick;
  final int price;
  final List<int> prices;
  final int? selectedAmount;

  const DonationItem({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.onDonateButtonClick,
    required this.price,
    required this.prices,
    this.selectedAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.w),
      child: Container(
        width: 393.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image and title
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    imageUrl,
                    height: 60.w,
                    width: 60.w,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 60.w,
                        width: 60.w,
                        color: Colors.grey[300],
                        alignment: Alignment.center,
                        child:
                            Icon(Icons.broken_image, color: Colors.grey[700]),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Cause: $description',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Amount grid
            Container(
              padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 5.h),
              width: 323.w,
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 10.h,
                  crossAxisSpacing: 10.w,
                  childAspectRatio: 79.w / 46.h,
                ),
                itemCount: prices.length,
                itemBuilder: (context, index) {
                  final amount = prices[index];
                  final isSelected = selectedAmount == amount;

                  return GestureDetector(
                    onTap: () {
                      onDonateButtonClick(amount);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: isSelected ? Colors.orange : Colors.black12,
                          width: isSelected ? 2.w : 1.w,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '₹ $amount',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

class PrasadhamWidget extends StatefulWidget {
  const PrasadhamWidget({
    super.key,
    required this.onTotalAmountChange1,
    required this.onTotalAmountChange2,
    required this.prasadhams,
  });

  final void Function(int, String, int) onTotalAmountChange1;
  final void Function(int, String, int) onTotalAmountChange2;
  final List<temple.Donation> prasadhams;

  @override
  State<PrasadhamWidget> createState() => _PrasadhamWidgetState();
}

class _PrasadhamWidgetState extends State<PrasadhamWidget> {
  bool isSevaAdded = false;

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ExpansionTile(
          title: Text(
            appLocalization.prasadam,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF8D8E9F),
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...List.generate(widget.prasadhams.length, (idx) {
                    return ProductItem(
                      imageUrl: widget.prasadhams[idx].thumbnailUrl ?? '',
                      title: widget.prasadhams[idx].itemName ?? '',
                      description: widget.prasadhams[idx].description ?? '',
                      price: widget.prasadhams[idx].price?.toInt() ?? 0,
                      weight: widget.prasadhams[idx].quantity ?? '0 grams',
                      onTotalAmountChange: (v) {
                        widget.onTotalAmountChange1(v, 'Ladoo', 500);
                      },
                    );
                  })
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductItem extends StatefulWidget {
  final String imageUrl;
  final String title;
  final String description;
  final int price;
  final String weight;
  final void Function(int) onTotalAmountChange;

  const ProductItem({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.price,
    required this.weight,
    required this.onTotalAmountChange,
  });

  @override
  State<ProductItem> createState() => _ProductItemState();
}

class _ProductItemState extends State<ProductItem> {
  int quantity = 1;
  bool isAdded = false;
  late int totalAmount = 0;

  @override
  void initState() {
    super.initState();
    totalAmount = widget.price;
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              widget.imageUrl,
              height: 70,
              width: 70,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Cause:${widget.description}',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 10),
                GradientBorderContainer(
                  height: 32,
                  width: 120,
                  gradientColors: const [
                    Color(0xFFFFEAAE),
                    Color(0xFFCD9738),
                  ],
                  borderRadius: 12,
                  padding: EdgeInsets.zero,
                  child: Text(
                    widget.weight,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            children: [
              Text(
                '₹${widget.price.toString()}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SevaWidget extends StatefulWidget {
  const SevaWidget({
    super.key,
    required this.toggleSeva,
    required this.seva,
    required this.allTotalAmount,
    required this.selectedSlot,
    required this.templeData,
    required this.sevaBloc,
    required this.cartId,
  });

  final void Function(Seva) toggleSeva;
  final List<temple.Donation> seva;
  final int allTotalAmount;
  final String selectedSlot;
  final temp.SevaContent templeData;
  final SevaBloc sevaBloc;
  final int cartId;

  @override
  State<SevaWidget> createState() => _SevaWidgetState();
}

class _SevaWidgetState extends State<SevaWidget> {
  bool isSevaAdded = false;

  @override
  void initState() {
    isSevaAdded = widget.seva.any((e) => e.bookingDate != null);
    super.initState();
  }

  void toggleSevaState() {
    setState(() {
      isSevaAdded = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.seva.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.all(6),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                    padding: const EdgeInsets.all(7),
                    child: SevaItem(
                      cartId: widget.cartId,
                      imageUrl: widget.seva[index].thumbnailUrl ?? '',
                      title: widget.seva[index].itemName ?? '',
                      description: widget.seva[index].description ?? '',
                      price: widget.seva[index].price?.toInt() ?? 0,
                      resources: [],
                      onAddItem: (v) {
                        widget.toggleSeva(
                          Seva(
                            itemType: '',
                            itemId: widget.seva[index].itemId,
                            thumbnailUrl: widget.seva[index].thumbnailUrl,
                            price: widget.seva[index].price,
                            description: widget.seva[index].description,
                            itemName: widget.seva[index].itemName,
                          ),
                        );
                      },
                      allTotalAmount: widget.allTotalAmount,
                      selectedSlot: widget.selectedSlot,
                      temple: widget.templeData,
                      id: widget.seva[index].itemId ?? 0,
                      seva: widget.seva[index],
                      sevaContent: widget.templeData,
                      isAddedDateData: widget.seva[index].bookingDate != null,
                      sevaBloc: widget.sevaBloc,
                      sevaAdded: isSevaAdded,
                      onSevaStateChange: (bool value) => toggleSevaState(),
                    )),
              ),
            );
          },
        ),
      ),
    );
  }
}

class SevaItem extends StatefulWidget {
  final String imageUrl;
  final String title;
  final String description;
  final int price;
  final List<String> resources;
  final void Function(int) onAddItem;
  final int allTotalAmount;
  final String selectedSlot;
  final temp.SevaContent temple;
  final int id;
  final Donation seva;
  final SevaContent sevaContent;
  final bool isAddedDateData;
  final SevaBloc sevaBloc;
  final int? cartId;
  final bool sevaAdded;
  final ValueChanged<bool> onSevaStateChange;

  const SevaItem(
      {super.key,
      required this.imageUrl,
      required this.title,
      required this.description,
      required this.price,
      required this.resources,
      required this.onAddItem,
      required this.allTotalAmount,
      required this.selectedSlot,
      required this.temple,
      required this.id,
      required this.seva,
      required this.sevaContent,
      required this.isAddedDateData,
      required this.sevaBloc,
      this.cartId,
      required this.sevaAdded,
      required this.onSevaStateChange});

  @override
  State<SevaItem> createState() => _SevaItemState();
}

class _SevaItemState extends State<SevaItem> {
  bool isAdded = false;
  bool isAddedDate = false;
  bool isSevaAdded = false;

  @override
  void initState() {
    if (widget.seva.bookingDate != null) {
      isAdded = true;
      isAddedDate = true;
    }
    isSevaAdded = widget.sevaAdded;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  widget.imageUrl,
                  height: 70,
                  width: 70,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 70,
                      width: 70,
                      color: Colors.grey[300],
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.broken_image,
                        color: Colors.grey[700],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    8.hGap,
                    Text(
                      'Description:${widget.description}',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.w500),
                    ),
                    8.hGap,
                    if (widget.resources.isNotEmpty)
                      ...List.generate(
                        widget.resources.length,
                        (idx) => Text(
                          '${idx + 1}. ${widget.resources[idx]}',
                        ),
                      ),
                    8.hGap,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '₹${widget.price.toString()}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        GestureDetector(
                          onTap: (widget.sevaAdded) && !(isAdded)
                              ? () {}
                              : () {
                                  if (!isAdded) {
                                    widget.onAddItem(widget.price);
                                    setState(() {
                                      isAdded = true;
                                    });
                                  } else {
                                    widget.sevaBloc.add(RemoveSevaBooking(
                                        orderId: widget.seva.orderId ?? 0,
                                        itemId: widget.cartId ?? 0));
                                    widget.onAddItem(widget.price);
                                    widget.onSevaStateChange(false);
                                    setState(() {
                                      isSevaAdded = false;
                                      isAddedDate = false;
                                      isAdded = false;
                                    });
                                  }
                                },
                          child: GradientBorderContainer(
                            height: 32.h,
                            width: 117.w,
                            bgColor: (widget.sevaAdded) && !(isAdded)
                                ? Colors.grey
                                : Colors.white,
                            gradientColors: (widget.sevaAdded) && !(isAdded)
                                ? [
                                    Colors.grey,
                                    Colors.grey,
                                  ]
                                : const [
                                    Color(0xFFFFEAAE),
                                    Color(0xFFCD9738),
                                  ],
                            borderRadius:
                                (widget.sevaAdded) && !(isAdded) ? 6 : 8,
                            padding: EdgeInsets.zero,
                            child: Text(isAdded ? 'Remove' : 'Add'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          16.hGap,
          isAdded
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Select Seva Date & Time',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    16.hGap,
                    Container(
                      width: 311.w,
                      height: 52.h,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: isAddedDate && isAdded ? Colors.grey : null,
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: GestureDetector(
                        onTap: isAddedDate && isAdded
                            ? () {}
                            : () {
                                showModalBottomSheet(
                                  context: context,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(16)),
                                  ),
                                  isScrollControlled: true,
                                  builder: (context) {
                                    return SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height -
                                              150.h,
                                      child: SevaCalenderWidget(
                                          args: TimeSlotArgs(
                                        sevaId: widget.id,
                                        seva: widget.seva,
                                        sevaContent: widget.sevaContent,
                                      )),
                                    );
                                  },
                                );
                              },
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                isAddedDate && isAdded
                                    ? widget.seva.bookingDate ?? ""
                                    : 'DD/MM/YYYY, 00am - 00pm',
                                style: TextStyle(
                                  color: isAddedDate && isAdded
                                      ? Colors.black
                                      : Colors.grey.shade500,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            if (!(isAddedDate && isAdded))
                              CustomSvgIcons(
                                icon: SvgIcons.calendar2,
                                width: 20.w,
                                height: 20.h,
                                onTap: () {},
                              )
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
