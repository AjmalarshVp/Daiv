import 'package:daiv/module/community_screen/domain/community_repository_impl.dart';
import 'package:daiv/module/community_screen/presentation/bloc/community_bloc.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/explore_temple_data_with_all_item_model.dart'
    as temple;
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/data/temple_with_donations_model.dart';
import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_details_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_widgets.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_border_widget.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/constants/routes_name.dart';

class SingleExploreTempleScreen extends StatefulWidget {
  const SingleExploreTempleScreen({super.key, required this.temple});

  final Content temple;

  @override
  State<SingleExploreTempleScreen> createState() =>
      _SingleExploreTempleScreenState();
}

class _SingleExploreTempleScreenState extends State<SingleExploreTempleScreen> {
  int allTotalAmount = 0;
  bool isLoading = false;
  List<Content> exploreCommList = [];
  void calculateTotalAmount() {
    for (var i in AllData.sevas) {
      allTotalAmount += i.price?.toInt() ?? 0;
    }
    for (var i in AllData.donations) {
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

    return BlocProvider(
      create: (context) => _sevaBloc,
      child: CustomScaffold(
        appBar: CustomAppBar(
          title: widget.temple.templeName ?? '',
          searchIcon: true,
          notificationIcon: true,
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
                isLoading = false;
              }
            },
            builder: (context, state) {
              final appLocalization = AppLocalizations.of(context)!;

              return SingleChildScrollView(
                child: Column(
                  children: [
                    TempleImage(
                      templeImages: [widget.temple.templeThumbnailUrl ?? ''],
                    ),
                    const SizedBox(height: 5),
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
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 10),
                              BlocProvider(
                                create: (context) =>
                                    CommunityBloc(CommunityRepositoryImpl()),
                                child:
                                    BlocBuilder<CommunityBloc, CommunityState>(
                                  builder: (context, state) {
                                    if (isLoading) {
                                      return const Center(
                                        child: CircularProgressIndicator(),
                                      );
                                    }
                                    return CustomButton(
                                      label: isJoined
                                          ? appLocalization.leave
                                          : appLocalization.join,

                                      textColor: Colors.black,
                                      textAlign: TextAlign
                                          .center, // Add this line if supported

                                      bgColor: Colors.white,
                                      onPressed: () {
                                        context.read<CommunityBloc>().add(
                                              JoinCommunityEvent(
                                                widget.temple.templeId
                                                    .toString(),
                                              ),
                                            );
                                        setState(() {
                                          isJoined = !isJoined;
                                          if (isJoined) {
                                            CustomSnackBar(
                                              message:
                                                  appLocalization.channelJoined,
                                              context: context,
                                            ).showSuccess();
                                          } else {
                                            CustomSnackBar(
                                              message:
                                                  appLocalization.channelLeft,
                                              context: context,
                                            ).showSuccess();
                                          }
                                        });
                                      },
                                    );
                                  },
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.temple.mainDeityName ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              CustomSvgIcons(icon: SvgIcons.location_icon),
                              const SizedBox(width: 5),
                              Expanded(
                                child: Text(
                                  widget.temple.address ?? '',
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF8C5E26),
                                  ),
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
                              context
                                  .push(
                                Routes.exploreListScreen,
                                extra:
                                    exploreCommList, // Pass exploreCommList correctly
                              )
                                  .then((v) {
                                if (context.mounted) {
                                  context
                                      .read<CommunityBloc>()
                                      .add(GetCommunityEvent());
                                }
                              });
                            },
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                appLocalizations.seeMore as String,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF8C5E26),
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ),

                          // GestureDetector(
                          //   onTap: () {
                          //     context.push(
                          //       Routes.singleExploreTempleScreen,
                          //       extra: {
                          //         'temple': exploreCommList[1], // Pass selected temple
                          //         'exploreCommList': exploreCommList, // Pass explore list
                          //       },
                          //     );
                          //
                          //     // context.push(Routes.communityInfo);
                          //   },
                          //   child: const Align(
                          //     alignment: Alignment.centerLeft,
                          //     child: Text(
                          //       'Show More',
                          //       style: TextStyle(
                          //         fontSize: 14,
                          //         color: Color(0xFF8C5E26),
                          //         decoration: TextDecoration.underline,
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          const SizedBox(height: 2),

                          // GestureDetector(
                          //   onTap: () {
                          //     // context.push(Routes.sevaSeeMoreScreen);
                          //   },
                          //   child: const Align(
                          //     alignment: Alignment.centerRight,
                          //     child: Text(
                          //       'Show More',
                          //       style: TextStyle(
                          //         fontSize: 14,
                          //         color: Color(0xFF8C5E26),
                          //         decoration: TextDecoration.underline,
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          const SizedBox(height: 8),
                          /*Row(
                            children: [
                              ..._buildRatingStars(
                                  widget.temple.rating!.toDouble()),
                              const SizedBox(width: 8),
                              Text(
                                '${widget.temple.rating}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),*/
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              /*Text(
                                formatReviewCount(0),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black54,
                                ),
                              ),*/
                              GestureDetector(
                                onTap: () async {
                                  ShareResult result;
                                  if (canShare) {
                                    canShare = false;

                                    result = await Share.share(
                                        appLocalizations.templeShare(
                                            widget.temple.templeName ?? ''));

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
                                  height: 15,
                                  width: 15,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (templeData != null)
                      if (templeData!.sevas.isNotEmpty)
                        SevaWidget(
                          seva: templeData!.sevas,
                          onSevaAdd1: (v, name) {
                            for (var i in AllData.sevas) {
                              if (i.itemName != name) {
                                AllData.sevas.add(
                                  Seva(
                                    itemType: '',
                                    itemId: 0,
                                    thumbnailUrl: '',
                                    price: v,
                                    description: '',
                                    itemName: name,
                                  ),
                                );
                                calculateTotalAmount();
                              }
                            }
                          },
                          onSevaAdd2: (v, name) {
                            for (var i in AllData.sevas) {
                              if (i.itemName != name) {
                                AllData.sevas.add(
                                  Seva(
                                    itemType: '',
                                    itemId: 0,
                                    thumbnailUrl: '',
                                    price: v,
                                    description: '',
                                    itemName: name,
                                  ),
                                );
                                calculateTotalAmount();
                              }
                            }
                          },
                          onSevaAdd3: (v, name) {
                            AllData.sevas.add(
                              Seva(
                                itemType: '',
                                itemId: 0,
                                thumbnailUrl: '',
                                price: v,
                                description: '',
                                itemName: name,
                              ),
                            );
                            calculateTotalAmount();
                          },
                        ),
                    if (templeData != null)
                      if (templeData!.donations.isNotEmpty)
                        DonationWidget(
                          donations: templeData!.donations,
                          onDonationAdd1: (v, title) {
                            // print('val is $v');
                            // for (var i in AllData.donations) {
                            //   if (i.itemName != title) {
                            //     AllData.donations.add(
                            //       Donation(
                            //         itemId: 0,
                            //         itemName: title,
                            //         description: '',
                            //         price: v,
                            //         thumbnailUrl: '',
                            //         itemType: '',
                            //       ),
                            //     );
                            //     calculateTotalAmount();
                            //   }
                            // }
                          },
                          onDonationAdd2: (v, title) {
                            // for (var i in AllData.donations) {
                            //   if (i.itemName != title) {
                            //     AllData.donations.add(
                            //       Donation(
                            //         itemId: 0,
                            //         itemName: title,
                            //         description: '',
                            //         price: v,
                            //         thumbnailUrl: '',
                            //         itemType: '',
                            //       ),
                            //     );
                            //     calculateTotalAmount();
                            //   }
                            // }
                          },
                          onDonationAdd3: (v, title) {
                            // for (var i in AllData.donations) {
                            //   if (i.itemName != title) {
                            //     AllData.donations.add(
                            //       Donation(
                            //         itemId: 0,
                            //         itemName: title,
                            //         description: '',
                            //         price: v,
                            //         thumbnailUrl: '',
                            //         itemType: '',
                            //       ),
                            //     );
                            //     calculateTotalAmount();
                            //   }
                            // }
                          },
                        ),
                    if (templeData != null)
                      if (templeData!.prasadhams.isNotEmpty)
                        PrasadhamWidget(
                          prasadhams: templeData!.prasadhams,
                          onTotalAmountChange1: (v, name, q) {
                            for (var i in AllData.prasadhams) {
                              if (i.name != name) {
                                AllData.prasadhams.add(
                                  PrasadhamTempModel(
                                    price: v,
                                    name: name,
                                    quantitiy: q,
                                  ),
                                );
                                calculateTotalAmount();
                              }
                            }
                          },
                          onTotalAmountChange2: (v, name, q) {
                            for (var i in AllData.prasadhams) {
                              if (i.name != name) {
                                AllData.prasadhams.add(
                                  PrasadhamTempModel(
                                    price: v,
                                    name: name,
                                    quantitiy: q,
                                  ),
                                );
                                calculateTotalAmount();
                              }
                            }
                          },
                        ),
                  ],
                ),
              );
            },
          ),
        ),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Divider(
              color: Theme.of(context).disabledColor,
            ),
            Row(
              children: [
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
                      label: AppLocalizations.of(context)!.contactUs,
                      isDisable: false,
                      bgColor: null,
                      onPressed: () {
                        showBottomSheet(context);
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
                                color: Color(0xFFA06329),
                                decoration: TextDecoration.underline,
                                decorationColor: Color(0xFFA06329),
                              ),
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              Clipboard.setData(
                                  ClipboardData(text: 'support@daiv.co.in'));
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
                                color: Color(0xFFA06329),
                                decoration: TextDecoration.underline,
                                decorationColor: Color(0xFFA06329),
                              ),
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              Clipboard.setData(
                                  ClipboardData(text: '+91 8951264763'));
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
  static final List<Donation> donations = [];
  static final List<PrasadhamTempModel> prasadhams = [];
  static final List<Seva> sevas = [];
}

class PrasadhamTempModel {
  final String name;
  final int quantitiy;
  final int price;

  PrasadhamTempModel(
      {required this.name, required this.quantitiy, required this.price});
}

class DonationWidget extends StatelessWidget {
  const DonationWidget({
    super.key,
    required this.onDonationAdd1,
    required this.onDonationAdd2,
    required this.onDonationAdd3,
    required this.donations,
  });

  final void Function(int, String) onDonationAdd1;
  final void Function(int, String) onDonationAdd2;
  final void Function(int, String) onDonationAdd3;
  final List<temple.Donation> donations;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(6),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ExpansionTile(
          title: Text(
            appLocalizations.donation,
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF8D8E9F),
              fontWeight: FontWeight.w600,
            ),
          ),
          children: List.generate(donations.length, (idx) {
            return DonationItem(
              price: donations[idx].price?.toInt() ?? 0,
              imageUrl: donations[idx].thumbnailUrl ?? '',
              title: donations[idx].itemName ?? "",
              description: 'Minimum Amount - ₹${donations[idx].price}',
              onDonateButtonClick: (v) {
                onDonationAdd1(v, 'Anna Danam');
              },
            );
          }),
          // children: [
          //   DonationItem(
          //     imageUrl:
          //         'https://static.sadhguru.org/d/46272/1653300374-annadhanam-1000x600.jpg',
          //     title: 'Anna Danam',
          //     description: 'Minimum Amount - ₹800',
          //     onDonateButtonClick: (v) {
          //       onDonationAdd1(v, 'Anna Danam');
          //     },
          //   ),
          //   10.hGap,
          //   DonationItem(
          //     imageUrl:
          //         'https://www.pillaicenter.com/specials/wp-content/uploads/2023/05/Individual-Vastra-Dhanam400.jpg',
          //     title: 'Vastra Danam',
          //     description: 'Minimum Amount - ₹800',
          //     onDonateButtonClick: (v) {
          //       onDonationAdd2(v, 'Vastra Danam');
          //     },
          //   ),
          //   10.hGap,
          //   DonationItem(
          //     imageUrl:
          //         'https://repository.education.gov.in/wp-content/uploads/bfi_thumb/ie-1-o7efl4akagds809as1la7z2u7o2x3py6j3j8dak1nc.jpg',
          //     title: 'Education Danam',
          //     description: 'Minimum Amount - ₹800',
          //     onDonateButtonClick: (v) {
          //       onDonationAdd3(v, 'Education Danam');
          //     },
          //   ),
          // ],
        ),
      ),
    );
  }
}

class DonationItem extends StatefulWidget {
  final String imageUrl;
  final String title;
  final String description;
  final void Function(int) onDonateButtonClick;
  final int price;

  const DonationItem({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.onDonateButtonClick,
    required this.price,
  });

  @override
  State<DonationItem> createState() => _DonationItemState();
}

class _DonationItemState extends State<DonationItem> {
  bool isTextFieldVisible = false;
  // int minimumAmount = 800;
  final _donateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  widget.imageUrl,
                  height: 35,
                  width: 35,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.3,
                child: Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              30.wGap,
              /*GestureDetector(
                onTap: () {
                  setState(() {
                    isTextFieldVisible = !isTextFieldVisible;
                    if (!isTextFieldVisible) {
                      widget.onDonateButtonClick(0);
                    }
                  });
                },
                child: GradientBorderContainer(
                  height: 32,
                  width: 120,
                  gradientColors: const [
                    Color(0xFFFFEAAE),
                    Color(0xFFCD9738),
                  ],
                  borderRadius: 8,
                  padding: EdgeInsets.zero,
                  child: Text(isTextFieldVisible ? 'Remove' : 'Add'),
                ),
              ),*/
            ],
          ),

          Text(
            appLocalization.minimumAmountDonation(
              widget.price.toString(),
            ),
            style: const TextStyle(
              color: Color(0xFF67687C),
            ),
          ),
          // Text(
          //
          //
          //
          //
          //   'Minimum amount - ₹$minimumAmount',
          //   style: const TextStyle(
          //     color: Color(0xFF67687C),
          //   ),
          // ),
          Visibility(
            visible: isTextFieldVisible,
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 60.h,
                    child: TextFormField(
                      controller: _donateController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Theme.of(context).disabledColor,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Theme.of(context).disabledColor,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Theme.of(context).disabledColor,
                          ),
                        ),
                        hintText: appLocalization.amount,
                        suffix: GestureDetector(
                          onTap: () {
                            // if (isTextFieldVisible) {
                            //   final amount =
                            //       int.parse(_donateController.text.trim());
                            //   if (amount >= minimumAmount) {
                            //     widget.onDonateButtonClick(amount);
                            //   }
                            // } else {
                            //   widget.onDonateButtonClick(0);
                            // }
                          },
                          child: GradientBorderContainer(
                            height: 32,
                            width: 120,
                            gradientColors: const [
                              Color(0xFFFFEAAE),
                              Color(0xFFCD9738),
                            ],
                            borderRadius: 8,
                            padding: EdgeInsets.zero,
                            child: Text(
                              appLocalization.donate,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PrasadhamWidget extends StatelessWidget {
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
            style: TextStyle(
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
                  /*const Text(
                    'Check delivery',
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                  10.hGap,
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextFormField(
                          textEditingController: TextEditingController(),
                          hintText: 'Enter pincode',
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {
                          // Handle check pincode logic
                          CustomSnackBar(
                            context: context,
                            message: 'Not able to check right now',
                          ).showWarning();
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Check',
                          style: TextStyle(
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),*/
                  // Row(
                  //   children: [
                  //     CustomSvgIcons(
                  //       icon: SvgIcons.box,
                  //     ),
                  //     const SizedBox(width: 5),
                  //     Text(
                  //       appLocalization.expectedDeliveryIn7to8Days,
                  //       style: const TextStyle(color: Colors.grey),
                  //     ),
                  //   ],
                  // ),
                  // const SizedBox(height: 10),
                  // Product List
                  ...List.generate(prasadhams.length, (idx) {
                    return ProductItem(
                      imageUrl: prasadhams[idx].thumbnailUrl ?? '',
                      title: prasadhams[idx].itemName ?? '',
                      description: prasadhams[idx].description ?? '',
                      price: prasadhams[idx].price?.toInt() ?? 0,
                      weight: prasadhams[idx].quantity ?? '0 grams',
                      onTotalAmountChange: (v) {
                        onTotalAmountChange1(v, 'Ladoo', 500);
                      },
                    );
                  })
                  // ProductItem(
                  //   imageUrl:
                  //       'https://www.ruchikrandhap.com/wp-content/uploads/2020/09/Coconut-Laddoos_1-1.jpg',
                  //   title: 'Ladoo',
                  //   description:
                  //       'The Meenakshi Temple complex is literally a city – one of the largest of its kind in India and undoubtedly one of the oldest too.',
                  //   price: 1600,
                  //   weight: '500 grams',
                  //   onTotalAmountChange: (v) {
                  //     onTotalAmountChange1(v, 'Ladoo', 500);
                  //   },
                  // ),
                  // ProductItem(
                  //   imageUrl:
                  //       'https://www.relishthebite.com/wp-content/uploads/2015/01/CurdRice-3.jpg',
                  //   title: 'Curd Rice',
                  //   description:
                  //       'The Meenakshi Temple complex is literally a city – one of the largest...',
                  //   price: 800,
                  //   weight: '500 grams',
                  //   onTotalAmountChange: (v) {
                  //     onTotalAmountChange1(v, 'Curd Rice', 500);
                  //   },
                  // ),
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
                  widget.description,
                  maxLines: 2,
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
              /*  const SizedBox(height: 10),
              if (isAdded)
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        if (quantity > 1) {
                          setState(() {
                            quantity--;
                            totalAmount -= widget.price;
                            widget.onTotalAmountChange(totalAmount);
                          });
                        } else {
                          setState(() {
                            isAdded = false;
                          });
                        }
                      },
                      icon: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Theme.of(context).disabledColor,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.all(3),
                        child: const Icon(Icons.remove),
                      ),
                    ),
                    Text(
                      quantity.toString().padLeft(2, '0'),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          quantity++;
                          if (quantity > 1) {
                            isAdded = true;
                          }
                          totalAmount += widget.price;
                          widget.onTotalAmountChange(totalAmount);
                        });
                      },
                      icon: const GradientBorderContainer(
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
                )
              else
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isAdded = true;
                    });
                  },
                  child: const GradientBorderContainer(
                    borderRadius: 8,
                    width: 117,
                    height: 32,
                    gradientColors: [
                      Color(0xFFFFEAAE),
                      Color(0xFFCD9738),
                    ],
                    padding: EdgeInsets.all(3),
                    child: Text('Add'),
                  ),
                ),*/
            ],
          ),
        ],
      ),
    );
  }
}

class SevaWidget extends StatelessWidget {
  const SevaWidget({
    super.key,
    required this.onSevaAdd1,
    required this.onSevaAdd2,
    required this.onSevaAdd3,
    required this.seva,
  });

  final void Function(int, String) onSevaAdd1;
  final void Function(int, String) onSevaAdd2;
  final void Function(int, String) onSevaAdd3;
  final List<temple.Donation> seva;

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
            appLocalization.seva,
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF8D8E9F)),
          ),
          children: [
            Padding(
              padding: EdgeInsets.all(7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(seva.length, (idx) {
                  return SevaItem(
                    imageUrl: seva[idx].thumbnailUrl ?? '',
                    title: seva[idx].itemName ?? '',
                    description: seva[idx].description ?? '',
                    price: seva[idx].price?.toInt() ?? 0,
                    resources: [
                      // 'Prasadam will be Provided',
                    ],
                    onAddItem: (v) {
                      onSevaAdd1(v, 'Bhajan Seva');
                    },
                  );
                }),
                // children: [
                //   // Seva List
                //   SevaItem(
                //     imageUrl:
                //         'https://i.ytimg.com/vi/GKXTBHAwTt8/maxresdefault.jpg',
                //     title: 'Bhajan Seva',
                //     description:
                //         'The Meenakshi Temple complex is literally a city – one of the largest of its kind in India and undoubtedly one of the oldest too.',
                //     price: 800,
                //     resources: [
                //       'Prasadam will be Provided',
                //     ],
                //     onAddItem: (v) {
                //       onSevaAdd1(v, 'Bhajan Seva');
                //     },
                //   ),
                //   SevaItem(
                //     imageUrl:
                //         'https://tirupatibalajitravels.co.in/wp-content/uploads/2024/02/Archana-Seva.webp',
                //     title: 'Archana Seva',
                //     description:
                //         'The Meenakshi Temple complex is literally a city – one of the largest...',
                //     price: 500,
                //     resources: [
                //       'Prasadam will be Provided',
                //       'Video recording is available',
                //     ],
                //     onAddItem: (v) {
                //       onSevaAdd1(v, 'Archana Seva');
                //     },
                //   ),
                //   SevaItem(
                //     imageUrl:
                //         'https://www.ttdbookingonline.in/wp-content/uploads/2017/07/Abhishekam_Sevaa.jpg',
                //     title: 'Abhishekam Seva',
                //     description:
                //         'The Meenakshi Temple complex is literally a city – one of the largest...',
                //     price: 400,
                //     resources: [
                //       'Prasadam will be Provided',
                //     ],
                //     onAddItem: (v) {
                //       onSevaAdd1(v, 'Abhishekam Seva');
                //     },
                //   ),
                // ],
              ),
            ),
          ],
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

  const SevaItem({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.price,
    required this.resources,
    required this.onAddItem,
  });

  @override
  State<SevaItem> createState() => _SevaItemState();
}

class _SevaItemState extends State<SevaItem> {
  bool isAdded = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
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
                      widget.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 10),
                    if (widget.resources.isNotEmpty)
                      ...List.generate(
                        widget.resources.length,
                        (idx) => Text(
                          '${idx + 1}. ${widget.resources[idx]}',
                        ),
                      ),
                    5.hGap,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '₹${widget.price.toString()}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        /*GestureDetector(
                          onTap: () {
                            if (!isAdded) {
                              widget.onAddItem(widget.price);
                              setState(() {
                                isAdded = true;
                              });
                            } else {
                              widget.onAddItem(0);
                              setState(() {
                                isAdded = false;
                              });
                            }
                          },
                          child: GradientBorderContainer(
                            height: 32,
                            width: 120,
                            gradientColors: [
                              Color(0xFFFFEAAE),
                              Color(0xFFCD9738),
                            ],
                            borderRadius: 8,
                            padding: EdgeInsets.zero,
                            child: Text(isAdded ? 'Remove' : 'Add'),
                          ),
                        ),*/
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
