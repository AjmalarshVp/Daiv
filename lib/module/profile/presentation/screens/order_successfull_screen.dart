import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/pujari/presentation/widgets/my_cart_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/routes_name.dart';
import '../widgets/action_button_widget.dart';
import '../widgets/billing_card_widget.dart';
import 'arguments/pujari_order_details_args.dart';

class OrderDetailsArgs {
  final int bookingId;
  final PurohitDetails purohitDetails;
  final String samagriList;
  final String address;
  final int price;
  final int tax;
  final int mudraSavings;
  final int platformFee;
  final int totalAmount;

  OrderDetailsArgs({
    required this.bookingId,
    required this.purohitDetails,
    required this.samagriList,
    required this.address,
    required this.price,
    required this.tax,
    required this.mudraSavings,
    required this.platformFee,
    required this.totalAmount,
  });
}

class PurohitDetails {
  final int purohitId;
  final String profilePictureUrl;
  final String name;
  final String samagriStatus;
  final String bookingDate;
  final String bookingTime;
  final String mode;
  final String pujaName;

  PurohitDetails({
    required this.purohitId,
    required this.profilePictureUrl,
    required this.name,
    required this.samagriStatus,
    required this.bookingDate,
    required this.bookingTime,
    required this.mode,
    required this.pujaName,
  });
}

class SuccessfulOrderScreen extends StatelessWidget {
  final OrderDetailsArgs args;

  const SuccessfulOrderScreen({
    super.key,
    required this.args,
  });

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                16.hGap,

                // Pujari Details Card
                MyCartWidget(
                  cartImage: args.purohitDetails.profilePictureUrl,
                  PujariName: args.purohitDetails.name,
                  selectedPrize: '₹${args.price}',
                  selectedPreference: args.purohitDetails.samagriStatus,
                  scheduleDate:
                      'Scheduled for ${args.purohitDetails.bookingDate}',
                  timeslot: 'Time: ${args.purohitDetails.bookingTime}',
                  mode: args.purohitDetails.mode,
                ),

                24.hGap,

                // Puja Samagri Section
                _buildSectionTitle('Puja Samagri'),
                12.hGap,
                _buildSamagriCard(context),

                24.hGap,

                // Puja Location Section
                _buildSectionTitle('Puja Location'),
                12.hGap,
                _buildLocationCard(context),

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
                  pujariPrice: args.price,
                  pujaItems: args.tax,
                  tax: args.platformFee,
                  couponDiscount: args.mudraSavings,
                  mudraSavings: args.mudraSavings,
                  platformFee: args.platformFee,
                  totalAmount: args.totalAmount,
                ),
                // _buildBillingCard(),

                24.hGap,

                // Download Receipt Button
                CommonElevatedButton(
                  width: MediaQuery.of(context).size.width,
                  onPressed: () {
                    // Handle download receipt
                    context.push(
                      Routes.pujariOrderDetailsScreen,
                      extra: PujariOrderDetailsArgs(
                        bannerImage:
                            'https://images.unsplash.com/photo-1582735689369-4fe89db7114c?w=600',
                        bannerDate: '16 Oct 2024',
                        templeName: 'Shri Ayyappa Swamy Temple',
                        sevaName: 'Darshanam Seva',
                        endOfAdharshan: 'End of adharshan & darshans',
                        sevaStatus: SevaStatus(
                          sevaBooked: StatusItem(
                            title: 'Seva Booked',
                            date: 'Date: 16 Oct 2024',
                            isCompleted: true,
                          ),
                          preparationDone: StatusItem(
                            title: 'Preparation Done',
                            date: 'Date: 16 Oct 2024',
                            isCompleted: true,
                          ),
                          performed: StatusItem(
                            title: 'Performed',
                            date: null,
                            isCompleted: false,
                            hasVideo: false,
                          ),
                        ),
                        yajamanaDetails: [
                          YajamanaDetail(
                              label: 'Name', value: 'Chitra, Akila, NA'),
                          YajamanaDetail(
                              label: 'Nakshatra', value: 'Ashwini, NA'),
                          YajamanaDetail(
                              label: 'Name', value: 'Chitra, Leo, NA'),
                          YajamanaDetail(
                              label: 'Name', value: 'Chitra, Leo, NA'),
                        ],
                        contact: '9012805357',
                        billingDetails: BillingDetails(
                          itemTotal: 1400,
                          tax: 100,
                          couponDiscount: 50,
                          savingUsingMudra: 50,
                          platformFee: 20,
                          totalAmount: 1870,
                        ),
                      ),
                    );
                  },
                  label: 'Download Receipt',
                ),

                24.hGap,
              ],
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
                  if (args.samagriList.isNotEmpty) {
                    // You can implement download logic here
                    final Uri url = Uri.parse(args.samagriList);
                    if (await canLaunchUrl(url)) {
                      await launchUrl(url);
                    }
                  }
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

  Widget _buildLocationCard(BuildContext context) {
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
            args.address,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              fontFamily: "Manrope",
              color: Colors.black,
            ),
          ),
          // 12.hGap,
          const Row(
            children: [
              Text(
                'Contact : ',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: "Manrope",
                  color: Colors.black,
                ),
              ),
              Text(
                '9602805357',
                style: TextStyle(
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

// Widget _buildActionButton(
//     BuildContext context, String label, VoidCallback onPressed) {
//   return GestureDetector(
//     onTap: onPressed,
//     child: Container(
//       padding: EdgeInsets.symmetric(vertical: 14.w),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: Color(0xFF8C5E26), width: 1),
//       ),
//       child: Center(
//         child: Text(
//           label,
//           style: const TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w500,
//             fontFamily: "Manrope",
//             color: Color(0xFF020101),
//           ),
//         ),
//       ),
//     ),
//   );
// }

// Widget _buildBillingCard() {
//   return Container(
//     width: double.infinity,
//     padding: EdgeInsets.all(16.w),
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(12),
//       border: Border.all(color: Colors.grey.shade300),
//     ),
//     child: Column(
//       children: [
//         _buildBillingRow('Pujari Price', '₹${args.price}', isRegular: true),
//         10.hGap,
//         _buildBillingRow('Puja Items', '₹${args.tax}', isRegular: true),
//         10.hGap,
//         _buildBillingRow('Tax', '₹${args.platformFee}', isRegular: true),
//         10.hGap,
//         _buildBillingRow(
//           'Coupon Discount',
//           '-₹${args.mudraSavings}',
//           textColor: Color(0xFF47B881),
//           isRegular: true,
//         ),
//         10.hGap,
//         _buildBillingRow(
//           'Savings using Mudra',
//           '-₹${args.mudraSavings}',
//           textColor: Color(0xFF47B881),
//           isRegular: true,
//         ),
//         10.hGap,
//         _buildBillingRow('Platform Fee', '₹${args.platformFee}',
//             isRegular: true),
//         16.hGap,
//         // Divider(color: Colors.grey.shade300, thickness: 1),
//         // 16.hGap,
//         _buildBillingRow('Total Amount', '₹${args.totalAmount}',
//             isBold: true),
//       ],
//     ),
//   );
// }

// Widget _buildBillingRow(
//   String label,
//   String amount, {
//   Color? textColor,
//   bool isBold = false,
//   bool isRegular = false,
//   // }) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: isRegular ? 14 : 16,
//             fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
//             fontFamily: "Manrope",
//             color: textColor ?? Colors.black,
//           ),
//         ),
//         Text(
//           amount,
//           style: TextStyle(
//             fontSize: isRegular ? 14 : 17,
//             fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
//             fontFamily: "CabinetGrotesk",
//             color: textColor ?? Colors.black,
//           ),
//         ),
//       ],
//     );
//   }
}
