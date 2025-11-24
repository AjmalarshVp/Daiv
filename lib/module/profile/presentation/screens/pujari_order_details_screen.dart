// import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
// import 'package:daiv/utils/common_widgets/custom_button.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter/material.dart';
//
// import '../widgets/billing_card_widget.dart';
// import '../widgets/seva_status_timeline_widget.dart';
// import '../widgets/yajamana_details_widget.dart';
// import '../arguments/pujari_order_details_args.dart';
//
// class PujariOrderDetailsScreen extends StatelessWidget {
//   final PujariOrderDetailsArgs args;
//
//   const PujariOrderDetailsScreen({
//     super.key,
//     required this.args,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return CustomScaffold(
//       backgroundColor: Colors.white,
//       // KEEPING CustomAppBar but with white background
//       appBar: CustomAppBar(
//         title: 'Order Details',
//         // backGroundColor: , // CHANGED: White background for app bar
//         // centerTitle: true,
//       ),
//
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // CHANGED: Banner image with border radius and margin
//             100.hGap,
//             Container(
//               margin: EdgeInsets.all(16.w), // Added margin around banner
//               width: double.infinity,
//               height: 200.h,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(10.w),
//                 // Added border radius
//                 image: DecorationImage(
//                   image: NetworkImage(args.bannerImage),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//
//             // CHANGED: All content in a separate container with padding
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16.w),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Temple Name
//                   Text(
//                     args.templeName,
//                     style: const TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w700,
//                       fontFamily: "CabinetGrotesk",
//                       color: Colors.black,
//                     ),
//                   ),
//                   8.hGap,
//
//                   // Seva Name
//                   Text(
//                     args.sevaName,
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       fontFamily: "Manrope",
//                       color: Colors.black,
//                     ),
//                   ),
//                   4.hGap,
//
//                   // End of Adharshan message
//                   Text(
//                     args.endOfAdharshan,
//                     style: TextStyle(
//                       fontSize: 12,
//                       fontWeight: FontWeight.w400,
//                       fontFamily: "Manrope",
//                       color: Colors.grey.shade600,
//                     ),
//                   ),
//                   20.hGap,
//
//                   // Status Timeline
//                   SevaStatusTimelineWidget(sevaStatus: args.sevaStatus),
//
//                   24.hGap,
//
//                   // Seva Details Title - OUTSIDE the container (like Billing)
//                   _buildSectionTitle('Seva Details'),
//                   12.hGap,
//
//                   // CHANGED: White container for Yajamana Details and Contact only
//                   Container(
//                     width: double.infinity,
//                     padding: EdgeInsets.all(16.w),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.grey.shade300),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Yajamana Details Label
//                         const Text(
//                           'Yajamana Details:',
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                             fontFamily: "Manrope",
//                             color: Colors.black,
//                           ),
//                         ),
//                         8.hGap,
//
//                         // Dynamic Yajamana Details List
//                         YajamanaDetailsWidget(details: args.yajamanaDetails),
//
//                         16.hGap,
//
//                         // Contact Information
//                         Row(
//                           children: [
//                             const Text(
//                               'Contact : ',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600,
//                                 fontFamily: "Manrope",
//                                 color: Colors.black,
//                               ),
//                             ),
//                             Text(
//                               args.contact,
//                               style: const TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w400,
//                                 fontFamily: "Manrope",
//                                 color: Colors.black,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   24.hGap,
//
//                   // Billing Section
//                   _buildSectionTitle('Billing'),
//                   12.hGap,
//                   BillingCardWidget(
//                     pujariPrice: args.billingDetails.itemTotal,
//                     pujaItems: 0,
//                     tax: args.billingDetails.tax,
//                     couponDiscount: args.billingDetails.couponDiscount,
//                     mudraSavings: args.billingDetails.savingUsingMudra,
//                     platformFee: args.billingDetails.platformFee,
//                     totalAmount: args.billingDetails.totalAmount,
//                   ),
//
//                   24.hGap,
//
//                   // Download Receipt Button
//                   CommonElevatedButton(
//                     width: double.infinity,
//                     onPressed: () {
//                       // Handle download receipt
//                     },
//                     label: 'Download Receipt',
//                   ),
//
//                   24.hGap,
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Section title helper
//   Widget _buildSectionTitle(String title) {
//     return Text(
//       title,
//       style: const TextStyle(
//         fontSize: 18,
//         fontWeight: FontWeight.w700,
//         color: Colors.black,
//         fontFamily: "CabinetGrotesk",
//       ),
//     );
//   }
// }
