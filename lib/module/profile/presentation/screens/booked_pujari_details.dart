import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/pujari/presentation/widgets/my_cart_widget.dart';
import 'package:daiv/module/tax_invoice/samagiri_pdf.dart';
import 'package:daiv/module/tax_invoice/seva_invoice.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../data/domain/profile_repository_impl.dart';
import '../bloc/edit_profile_bloc.dart';
import '../bloc/edit_profile_event.dart';
import '../bloc/edit_profile_state.dart';
import '../widgets/action_button_widget.dart';
import '../widgets/billing_card_widget.dart';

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
                          cartImage: state.pujariDetails.purohitDetails
                                  ?.profilePictureUrl ??
                              '',
                          PujariName:
                              state.pujariDetails.purohitDetails?.name ?? '',
                          selectedPrize: '₹${state.pujariDetails.price}',
                          selectedPreference: state.pujariDetails.purohitDetails
                                  ?.samagriStatus ??
                              '',
                          scheduleDate:
                              'Scheduled for ${state.pujariDetails.purohitDetails?.bookingDate?.day} ${_monthName(state.pujariDetails.purohitDetails?.bookingDate?.month ?? 0)} ${state.pujariDetails.purohitDetails?.bookingDate?.year}',
                          timeslot:
                              'Time: ${state.pujariDetails.purohitDetails?.bookingTime}',
                          mode: state.pujariDetails.purohitDetails?.mode ?? '',
                          pujaName:
                              state.pujariDetails.purohitDetails?.pujaName ??
                                  "",
                        ),

                        24.hGap,

                        _buildSectionTitle('Puja Samagri'),
                        12.hGap,
                        _buildSamagriCard(
                            context, state.pujariDetails.samagriList ?? ''),
                        24.hGap,

                        _buildSectionTitle('Puja Location'),
                        12.hGap,
                        _buildLocationCard(
                            context,
                            state.pujariDetails.address ?? '',
                            state.pujariDetails.contactNumber ?? '',
                            state.pujariDetails.purohitDetails?.mode ?? "",
                            state.pujariDetails.meetingLink ?? ''),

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

                        // Billing Section
                        _buildSectionTitle('Billing'),
                        12.hGap,
                        BillingCardWidget(
                          pujariPrice: state.pujariDetails.price ?? 0.0,
                          pujaItems: 0,
                          tax: state.pujariDetails.tax ?? 0.0,
                          couponDiscount:
                              state.pujariDetails.couponDiscount ?? 0.0,
                          mudraSavings: state.pujariDetails.mudraSavings ?? 0.0,
                          platformFee: state.pujariDetails.platformFee ?? 0.0,
                          totalAmount: state.pujariDetails.totalAmount ?? 0.0,
                        ),
                        // _buildBillingCard(),

                        24.hGap,

                        // Download Receipt Button
                        CommonElevatedButton(
                          width: MediaQuery.of(context).size.width,
                          onPressed: () async {
                            final pdf = await generatePujariPdf(
                                state.pujariDetails.invoiceData);
                            await saveSevaPdfToDownloads(pdf).then((onValue) {
                              if (onValue) {
                                CustomSnackBar(
                                        message: 'Invoice Download',
                                        context: context)
                                    .showSuccess();
                              } else {
                                CustomSnackBar(
                                        message: 'Error', context: context)
                                    .showSuccess();
                              }
                            });
                          },
                          label: 'Download Receipt',
                        ),

                        24.hGap,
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

  Widget _buildSamagriCard(BuildContext context, String samarigi) {
    return GestureDetector(
      onTap: () async {
        if (samarigi.isNotEmpty) {
          final pdf = await generateSamagiriPdf(samarigi);
          await saveSamagiriPdfToDownloads(pdf).then((onValue) {
            if (onValue) {
              CustomSnackBar(message: 'Samagiri Download', context: context)
                  .showSuccess();
            } else {
              CustomSnackBar(message: 'Error', context: context).showSuccess();
            }
          });
        }
      },
      child: Container(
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
      ),
    );
  }

  Widget _buildLocationCard(BuildContext context, String address, String num,
      String mode, String link) {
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
          GestureDetector(
            onTap: () async {
              if (mode != 'ONLINE') {
                final url = Uri.parse(link);
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                }
              }
            },
            child: Text(
              (mode != 'ONLINE') ? address : link,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                fontFamily: "Manrope",
                color: Colors.black,
              ),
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
