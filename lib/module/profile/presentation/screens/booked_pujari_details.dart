import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/pujari/presentation/widgets/my_cart_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../data/domain/profile_repository_impl.dart';
import '../bloc/edit_profile_bloc.dart';
import '../bloc/edit_profile_event.dart';
import '../bloc/edit_profile_state.dart';
import '../widgets/action_button_widget.dart';
import '../widgets/billing_card_widget.dart';
import '../arguments/pujari_order_details_args.dart';

class BookedPujariDetailsPage extends StatefulWidget {
  final int orderId;

  const BookedPujariDetailsPage({
    super.key,
    required this.orderId,
  });

  @override
  State<BookedPujariDetailsPage> createState() =>
      _BookedPujariDetailsPageState();
}

class _BookedPujariDetailsPageState extends State<BookedPujariDetailsPage> {
  late ProfileBloc profileBloc;

  @override
  void initState() {
    profileBloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(GetBookedPujariDetails(id: widget.orderId));
    super.initState();
  }

  String _monthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Booked Pujari',
        backGroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: BlocProvider(
              create: (context) => profileBloc,
              child: BlocBuilder<ProfileBloc, ProfileState>(
                builder: (context, state) {
                  if (state is BookedPujariDetailState) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        16.hGap,
                        MyCartWidget(
                          cartImage: state.sevaDetails.purohitDetails
                                  ?.profilePictureUrl ??
                              '',
                          PujariName:
                              state.sevaDetails.purohitDetails?.name ?? '',
                          selectedPrize: '₹${state.sevaDetails.price}',
                          selectedPreference:
                              state.sevaDetails.purohitDetails?.samagriStatus ??
                                  '',
                          scheduleDate:
                              'Scheduled for ${state.sevaDetails.purohitDetails?.bookingDate?.day} ${_monthName(state.sevaDetails.purohitDetails?.bookingDate?.month ?? 0)} ${state.sevaDetails.purohitDetails?.bookingDate?.year}',
                          timeslot:
                              'Time: ${state.sevaDetails.purohitDetails?.bookingTime}',
                          mode: state.sevaDetails.purohitDetails?.mode ?? '',
                        ),

                        24.hGap,

                        _buildSectionTitle('Puja Samagri'),
                        12.hGap,
                        _buildSamagriCard(context),
                        24.hGap,

                        _buildSectionTitle('Puja Location'),
                        12.hGap,
                        _buildLocationCard(context,state.sevaDetails.address??'','99999999999'),

                        24.hGap,

                        // Action Buttons
                        Row(
                          children: [
                            Expanded(
                              child: ActionButtonWidget(
                                label: 'Rate the Purohit',
                                onPressed: () {
                                  // Handle rate purohit
                                },
                              ),
                            ),
                            12.wGap,
                            Expanded(
                              child: ActionButtonWidget(
                                label: 'Chat with us',
                                onPressed: () {
                                  // Handle chat
                                },
                              ),
                            ),
                          ],
                        ),

                        24.hGap,
                        //
                        //   // Billing Section
                        //   _buildSectionTitle('Billing'),
                        //   12.hGap,
                        //   BillingCardWidget(
                        //     pujariPrice: args.price,
                        //     pujaItems: args.tax,
                        //     tax: args.platformFee,
                        //     couponDiscount: args.mudraSavings,
                        //     mudraSavings: args.mudraSavings,
                        //     platformFee: args.platformFee,
                        //     totalAmount: args.totalAmount,
                        //   ),
                        //   // _buildBillingCard(),
                        //
                        //   24.hGap,
                        //
                        //   // Download Receipt Button
                        //   CommonElevatedButton(
                        //     width: MediaQuery.of(context).size.width,
                        //     onPressed: () {
                        //       // Handle download receipt
                        //       context.push(
                        //         Routes.pujariOrderDetailsScreen,
                        //         extra: PujariOrderDetailsArgs(
                        //           bannerImage:
                        //               'https://images.unsplash.com/photo-1582735689369-4fe89db7114c?w=600',
                        //           bannerDate: '16 Oct 2024',
                        //           templeName: 'Shri Ayyappa Swamy Temple',
                        //           sevaName: 'Darshanam Seva',
                        //           endOfAdharshan: 'End of adharshan & darshans',
                        //           sevaStatus: SevaStatus(
                        //             sevaBooked: StatusItem(
                        //               title: 'Seva Booked',
                        //               date: 'Date: 16 Oct 2024',
                        //               isCompleted: true,
                        //             ),
                        //             preparationDone: StatusItem(
                        //               title: 'Preparation Done',
                        //               date: 'Date: 16 Oct 2024',
                        //               isCompleted: true,
                        //             ),
                        //             performed: StatusItem(
                        //               title: 'Performed',
                        //               date: null,
                        //               isCompleted: false,
                        //               hasVideo: false,
                        //             ),
                        //           ),
                        //           yajamanaDetails: [
                        //             YajamanaDetail(
                        //                 label: 'Name', value: 'Chitra, Akila, NA'),
                        //             YajamanaDetail(
                        //                 label: 'Nakshatra', value: 'Ashwini, NA'),
                        //             YajamanaDetail(
                        //                 label: 'Name', value: 'Chitra, Leo, NA'),
                        //             YajamanaDetail(
                        //                 label: 'Name', value: 'Chitra, Leo, NA'),
                        //           ],
                        //           contact: '9012805357',
                        //           billingDetails: BillingDetails(
                        //             itemTotal: 1400,
                        //             tax: 100,
                        //             couponDiscount: 50,
                        //             savingUsingMudra: 50,
                        //             platformFee: 20,
                        //             totalAmount: 1870,
                        //           ),
                        //         ),
                        //       );
                        //     },
                        //     label: 'Download Receipt',
                        //   ),
                        //
                        //   24.hGap,
                      ],
                    );
                  } else {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: Colors.black,
        fontFamily: "CabinetGrotesk",
      ),
    );
  }

  Widget _buildSamagriCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        // border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Download Samagri List',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: "Manrope",
                  color: Color(0xFF020101),
                ),
              ),
              CustomSvgIcons(
                onTap: () async {
                  // Handle download samagri list
                  // if (args.samagriList.isNotEmpty) {
                  //   // You can implement download logic here
                  //   final Uri url = Uri.parse(args.samagriList);
                  //   if (await canLaunchUrl(url)) {
                  //     await launchUrl(url);
                  //   }
                  // }
                },
                icon: SvgIcons.downloadicon, // Using existing download icon
                height: 20.h,
                width: 20.w,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLocationCard(BuildContext context,String address,String num) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        // border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            address,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              fontFamily: "Manrope",
              color: Colors.black,
            ),
          ),
          // 12.hGap,
           Row(
            children: [
              const Text(
                'Contact : ',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: "Manrope",
                  color: Colors.black,
                ),
              ),
              Text(
                num,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: "Manrope",
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
