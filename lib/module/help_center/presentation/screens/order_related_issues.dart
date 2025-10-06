// // import 'package:daiv/common_import.dart';
// // import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// // import 'package:daiv/module/help_center/presentation/widgets/issues_card.dart';
// // import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
// // import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// // import 'package:daiv/utils/constants/assets_path.dart';
// // import 'package:daiv/utils/constants/routes_name.dart';
// // import 'package:daiv/utils/extensions/num_extensions.dart';
// // import 'package:go_router/go_router.dart';
// //
// // class OrderRelatedIssues extends StatefulWidget {
// //   const OrderRelatedIssues({super.key});
// //
// //   @override
// //   State<OrderRelatedIssues> createState() => _OrderRelatedIssuesState();
// // }
// //
// // class _OrderRelatedIssuesState extends State<OrderRelatedIssues>
// //     with SingleTickerProviderStateMixin {
// //   late TabController _tabController;
// //
// //   @override
// //   void initState() {
// //     _tabController = TabController(length: 6, vsync: this);
// //     super.initState();
// //   }
// //
// //   void navigateToSevaRaisedIssue(String tabName) {
// //     final Map<String, List<String>> issuesMap = {
// //       'Seva': [
// //         'Seva not performed',
// //         'Payment not processed',
// //         'Video of Seva not received',
// //         'Prasad of Seva not received',
// //         'Seva cancelled but no refund',
// //         'Issue with temple service',
// //         'Other',
// //       ],
// //       'Pujari': [
// //         'Pujari did not arrive',
// //         'Puja not performed as scheduled',
// //         'Incorrect puja details',
// //         'Delay in pujari arrival',
// //         'Other'
// //       ],
// //       'Store': [
// //         'Delayed Shipment',
// //         'Incorrect Items Received',
// //         'Damaged Item',
// //         'Missing Item',
// //         'Payment Issues',
// //         'Unable to track order',
// //         'Other'
// //       ],
// //       'Prasadam': [
// //         'Prasad not delivered',
// //         'Received wrong prasad',
// //         'Prasad quantity incorrect',
// //         'Error in delivery address',
// //         'Request for cancellation not processed',
// //         'Unable to track order',
// //         'Other'
// //       ],
// //       'Donation': [
// //         'Donation not acknowledged',
// //         'No response from temple',
// //         'Donation confirmation delayed',
// //         'Error in donation details',
// //         'Payment not proceeded',
// //         'Wrong donation selected',
// //         'Other'
// //       ],
// //     };
// //
// //     final issues = issuesMap[tabName] ?? [];
// //     context.push(Routes.sevaRaisedIssue, extra: issues).then((onValue) {
// //       _tabController.animateTo(0);
// //     });
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final theme = Theme.of(context);
// //     return CustomScaffold(
// //       appBar: CustomAppBar(title: 'Order related Issues'),
// //       body: Container(
// //         // decoration: const BoxDecoration(
// //         //   image: DecorationImage(
// //         //     image: AssetImage(
// //         //       AssetsPath.bg,
// //         //     ),
// //         //     fit: BoxFit.fill,
// //         //   ),
// //         // ),
// //         child: SafeArea(
// //           child: Padding(
// //             padding: EdgeInsets.symmetric(horizontal: 15.w),
// //             child: Column(
// //               children: [
// //                 SizedBox(
// //                   height: 32.h,
// //                   child: TabBar(
// //                     controller: _tabController,
// //                     onTap: (index) {
// //                       final tabNames = [
// //                         'All',
// //                         'Seva',
// //                         'Pujari',
// //                         'Store',
// //                         'Prasadam',
// //                         'Donation'
// //                       ];
// //                       if (index > 0) {
// //                         navigateToSevaRaisedIssue(tabNames[index]);
// //                       }
// //                     },
// //                     dividerColor: Colors.transparent,
// //                     labelStyle: theme
// //                         .extension<TextStyleThemeExtension>()!
// //                         .bold14!
// //                         .copyWith(
// //                           color: const Color(0xffEC9F4F),
// //                         ),
// //                     unselectedLabelStyle: theme
// //                         .extension<TextStyleThemeExtension>()!
// //                         .bold14!
// //                         .copyWith(
// //                           color: const Color(0xff8D8E9F),
// //                         ),
// //                     indicatorSize: TabBarIndicatorSize.tab,
// //                     labelPadding: EdgeInsets.zero,
// //                     indicator: BoxDecoration(
// //                       borderRadius: BorderRadius.circular(8),
// //                       color: Colors.white,
// //                       boxShadow: [
// //                         BoxShadow(
// //                           color: Colors.black.withOpacity(0.3),
// //                           spreadRadius: 1,
// //                           blurRadius: 5,
// //                           offset: const Offset(0, 3),
// //                         )
// //                       ],
// //                     ),
// //                     tabs: const [
// //                       Tab(text: 'All'),
// //                       Tab(text: 'Seva'),
// //                       Tab(text: 'Pujari'),
// //                       Tab(text: 'Store'),
// //                       Tab(text: 'Prasadam'),
// //                       Tab(text: 'Donation'),
// //                     ],
// //                   ),
// //                 ),
// //                 24.hGap,
// //                 Expanded(
// //                   child: ListView.separated(
// //                     itemCount: 10,
// //                     separatorBuilder: (context, index) {
// //                       return 20.hGap;
// //                     },
// //                     itemBuilder: (context, index) {
// //                       return const IssuesCard(
// //                         cardName: '',
// //                         isSuccess: false,
// //                         showSuccess: true,
// //                       );
// //                     },
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// import 'package:daiv/common_import.dart';
// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/module/help_center/presentation/widgets/issues_card.dart';
// import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter/material.dart';
//
// /// ========================
// /// Model Class
// /// ========================
// class OrderRelatedIssues {
//   final int id;
//   final String orderItemType;
//   final String name;
//   final String? description;
//   final int? quantity;
//   final double? price;
//   final String? location;
//   final String status;
//   final DateTime updatedAt;
//
//   OrderRelatedIssues({
//     required this.id,
//     required this.orderItemType,
//     required this.name,
//     this.description,
//     this.quantity,
//     this.price,
//     this.location,
//     required this.status,
//     required this.updatedAt,
//   });
//
//   factory OrderRelatedIssues.fromJson(Map<String, dynamic> json) {
//     return OrderRelatedIssues(
//       id: json['id'],
//       orderItemType: json['orderItemType'] ?? '',
//       name: json['name'] ?? '',
//       description: json['description'],
//       quantity: json['quantity'],
//       price: (json['price'] as num?)?.toDouble(),
//       location: json['location'],
//       status: json['status'] ?? '',
//       updatedAt: DateTime.parse(json['updatedAt']),
//     );
//   }
// }
//
// /// ========================
// /// Main Screen
// /// ========================
// class OrderRelatedIssuesScreen extends StatefulWidget {
//   const OrderRelatedIssuesScreen({super.key});
//
//   @override
//   State<OrderRelatedIssuesScreen> createState() =>
//       _OrderRelatedIssuesScreenState();
// }
//
// class _OrderRelatedIssuesScreenState extends State<OrderRelatedIssuesScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//
//   /// Sample data (this will usually come from API)
//   final List<OrderRelatedIssues> _orders = [
//     OrderRelatedIssues.fromJson({
//       "id": 72,
//       "orderItemType": "SEVA",
//       "name": "tyvhbn",
//       "description": "erutigvhb\r\nghnmllk,'/\r\n4587yughb\r\nviykjln;k",
//       "quantity": null,
//       "price": null,
//       "location": "Bangalore",
//       "status": "Pending",
//       "updatedAt": "2025-09-24T05:36:42.685301Z"
//     }),
//     OrderRelatedIssues.fromJson({
//       "id": 134,
//       "orderItemType": "SEVA",
//       "name": "ydrdry",
//       "description": "Offering food",
//       "quantity": null,
//       "price": null,
//       "location": "Banglore",
//       "status": "Pending",
//       "updatedAt": "2025-07-24T09:38:39.323348Z"
//     }),
//     OrderRelatedIssues.fromJson({
//       "id": 141,
//       "orderItemType": "DONATION_CAMPAIGN",
//       "name": "Annadhanam for Devotees",
//       "description": null,
//       "quantity": null,
//       "price": 50.0,
//       "location": null,
//       "status": "Successful",
//       "updatedAt": "2025-07-24T09:38:39.323348Z"
//     }),
//   ];
//
//   @override
//   void initState() {
//     _tabController = TabController(length: 6, vsync: this);
//     super.initState();
//   }
//
//   /// Filter orders based on selected tab
//   List<OrderRelatedIssues> getFilteredOrders(String tabName) {
//     if (tabName == "All") return _orders;
//
//     switch (tabName) {
//       case "Seva":
//         return _orders.where((o) => o.orderItemType == "SEVA").toList();
//       case "Pujari":
//         return _orders.where((o) => o.orderItemType == "PUJARI").toList();
//       case "Store":
//         return _orders.where((o) => o.orderItemType == "STORE").toList();
//       case "Prasadam":
//         return _orders.where((o) => o.orderItemType == "PRASADAM").toList();
//       case "Donation":
//         return _orders
//             .where((o) => o.orderItemType.contains("DONATION"))
//             .toList();
//       default:
//         return [];
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final tabNames = ['All', 'Seva', 'Pujari', 'Store', 'Prasadam', 'Donation'];
//
//     return CustomScaffold(
//       appBar: CustomAppBar(title: 'Order related Issues'),
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 15.w),
//           child: Column(
//             children: [
//               /// TabBar
//               SizedBox(
//                 height: 32.h,
//                 child: TabBar(
//                   controller: _tabController,
//                   dividerColor: Colors.transparent,
//                   labelStyle: theme
//                       .extension<TextStyleThemeExtension>()!
//                       .bold14!
//                       .copyWith(color: const Color(0xffEC9F4F)),
//                   unselectedLabelStyle: theme
//                       .extension<TextStyleThemeExtension>()!
//                       .bold14!
//                       .copyWith(color: const Color(0xff8D8E9F)),
//                   indicatorSize: TabBarIndicatorSize.tab,
//                   labelPadding: EdgeInsets.zero,
//                   indicator: BoxDecoration(
//                     borderRadius: BorderRadius.circular(8),
//                     color: Colors.white,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.3),
//                         spreadRadius: 1,
//                         blurRadius: 5,
//                         offset: const Offset(0, 3),
//                       )
//                     ],
//                   ),
//                   tabs: const [
//                     Tab(text: 'All'),
//                     Tab(text: 'Seva'),
//                     Tab(text: 'Pujari'),
//                     Tab(text: 'Store'),
//                     Tab(text: 'Prasadam'),
//                     Tab(text: 'Donation'),
//                   ],
//                 ),
//               ),
//               24.hGap,
//
//               /// Tab Views
//               Expanded(
//                 child: TabBarView(
//                   controller: _tabController,
//                   children: tabNames.map((tabName) {
//                     final filteredOrders = getFilteredOrders(tabName);
//
//                     if (filteredOrders.isEmpty) {
//                       return const Center(child: Text("No orders found"));
//                     }
//
//                     return ListView.separated(
//                       itemCount: filteredOrders.length,
//                       separatorBuilder: (_, __) => 20.hGap,
//                       itemBuilder: (context, index) {
//                         final order = filteredOrders[index];
//                         return IssuesCard(
//                           cardName: order.name,
//                           isSuccess: order.status == "Successful",
//                           showSuccess: true,
//                         );
//                       },
//                     );
//                   }).toList(),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/shimmer/my_order_card_shimmer.dart';
import '../../../profile/data/domain/profile_repository_impl.dart';
import '../../../profile/data/model/order_list.dart';
import '../../../profile/presentation/screens/bloc/edit_profile_bloc.dart';
import '../../../profile/presentation/screens/bloc/edit_profile_event.dart';
import '../../../profile/presentation/screens/bloc/edit_profile_state.dart';

//OrderRelatedIssuesScreen
// class OrderRelatedIssuesScreen extends StatefulWidget {
//   const OrderRelatedIssuesScreen({super.key});
//
//   @override
//   State<OrderRelatedIssuesScreen> createState() =>
//       _OrderRelatedIssuesScreenState();
// }
//
// class _OrderRelatedIssuesScreenState extends State<OrderRelatedIssuesScreen> {
//   late String selectedType;
//   late ProfileBloc profileBloc;
//   List<OrderDatum> orderList = [];
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     selectedType = 'All';
//     profileBloc = ProfileBloc(profileRepository: ProfileRepository())
//       ..add(FetchUserOrderList());
//   }
//
//   /// filter orders based on selected type
//   List<OrderDatum> _getFilteredOrders() {
//     if (selectedType == 'All') {
//       return orderList;
//     } else {
//       return orderList
//           .where((order) =>
//               order.orderItemType != null &&
//               order.orderItemType!.toUpperCase() == selectedType.toUpperCase())
//           .toList();
//     }
//   }
//
//   /// map API orderItemType -> readable label
//   String _mapOrderType(String? type) {
//     switch (type) {
//       case "DAIV_BHARATHI_PUJA":
//         return "Seva";
//       case "PUJARI":
//         return "Pujari";
//       case "PRODUCT":
//         return "Store";
//       case "PRASADAM":
//         return "Prasadam";
//       case "DONATION_CAMPAIGN":
//         return "Donation";
//       default:
//         return "Unknown";
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     final appLocalization = AppLocalizations.of(context)!;
//
//     return BlocProvider(
//       create: (context) => profileBloc,
//       child: CustomScaffold(
//         key: widget.key,
//         backgroundColor: Colors.white,
//         appBar: CustomAppBar(
//           title: appLocalization.myOrder,
//         ),
//         body: BlocListener<ProfileBloc, ProfileState>(
//           listener: (context, state) {
//             if (state is GetUserOrderListState) {
//               isLoading = false;
//               setState(() {
//                 orderList = state.data;
//               });
//             }
//           },
//           child: BlocBuilder<ProfileBloc, ProfileState>(
//             builder: (context, state) {
//               return SafeArea(
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 10.w),
//                   child: isLoading
//                       ? const Center(child: CircularProgressIndicator())
//                       : Column(
//                           children: [
//                             // Tabs for filtering
//                             Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(10),
//                                 color: Colors.white,
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   _buildTabButton('All', 'All', style),
//                                   _buildTabButton(
//                                       'Seva', 'DAIV_BHARATHI_PUJA', style),
//                                   _buildTabButton('Pujari', 'PUJARI', style),
//                                   _buildTabButton('Store', 'PRODUCT', style),
//                                   _buildTabButton(
//                                       'Prasadam', 'PRASADAM', style),
//                                   _buildTabButton(
//                                       'Donation', 'DONATION_CAMPAIGN', style),
//                                 ],
//                               ),
//                             ),
//                             SizedBox(height: 10.h),
//                             // Order List
//                             Expanded(
//                               child: SingleChildScrollView(
//                                 child: Column(
//                                   children: _getFilteredOrders().isNotEmpty
//                                       ? _getFilteredOrders().map((order) {
//                                           return Column(
//                                             children: [
//                                               MyOrderCard(
//                                                 data: order,
//                                                 mapOrderType: _mapOrderType,
//                                               ),
//                                               const SizedBox(height: 5),
//                                             ],
//                                           );
//                                         }).toList()
//                                       : [
//                                           SizedBox(
//                                             height: 200,
//                                             child: Center(
//                                               child: Text(appLocalization
//                                                   .noOrdersFound),
//                                             ),
//                                           )
//                                         ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// Build each tab button
//   Widget _buildTabButton(String text, String type, TextStyleThemeExtension style) {
//     final bool isSelected = selectedType.trim().toUpperCase() == type.trim().toUpperCase();
//
//     return ElevatedButton(
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.white,
//         elevation: isSelected ? 3 : 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(10),
//         ),
//         side: BorderSide(
//           color: isSelected ? const Color(0xffAE6F29) : Colors.grey.shade300,
//         ),
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       ),
//       onPressed: () {
//         setState(() {
//           selectedType = type.trim(); // assign exact type
//         });
//       },
//       child: Text(
//         text,
//         style: style.regular12!.copyWith(
//           color: isSelected ? const Color(0xffAE6F29) : Colors.black,
//           fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//         ),
//       ),
//     );
//   }
//
// // Widget _buildTabButton(
// //     String text, String type, TextStyleThemeExtension style) {
// //   final bool isSelected = selectedType == type;
// //
// //   return Expanded(
// //     child: Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 4.0),
// //       child: ElevatedButton(
// //         style: ElevatedButton.styleFrom(
// //           foregroundColor: isSelected ? Colors.white : Colors.black,
// //           backgroundColor: isSelected ? Colors.white : Colors.transparent,
// //           elevation: isSelected ? 5 : 0,
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(10),
// //           ),
// //           side: BorderSide(
// //             color: isSelected ? Colors.white : Colors.transparent,
// //           ),
// //         ),
// //         onPressed: () {
// //           setState(() {
// //             selectedType = type;
// //           });
// //         },
// //         child: Text(
// //           text,
// //           style: style.regular12!.copyWith(
// //             color: isSelected ? const Color(0xffAE6F29) : Colors.black,
// //           ),
// //         ),
// //       ),
// //     ),
// //   );
// // }
// }
//
// class MyOrderCard extends StatelessWidget {
//   final OrderDatum data;
//   final String Function(String?) mapOrderType;
//
//   const MyOrderCard({
//     super.key,
//     required this.data,
//     required this.mapOrderType,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       margin: EdgeInsets.symmetric(vertical: 6.w),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(15),
//       ),
//       child: Padding(
//         padding: EdgeInsets.all(13.w),
//         child: Row(
//           children: [
//             /// Left side - main order info
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Title (mapped order type)
//                   Text(
//                     mapOrderType(data.orderItemType),
//                     style: const TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//
//                   // Subtitle 1 (name)
//                   if (data.name != null)
//                     Text(
//                       data.name!,
//                       style: TextStyle(
//                         fontSize: 13,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//
//                   const SizedBox(height: 4),
//
//                   // Subtitle 2 (description or qty)
//                   if (data.description != null && data.description!.isNotEmpty)
//                     Text(
//                       data.description!,
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(
//                         fontSize: 11,
//                         color: Colors.grey.shade500,
//                       ),
//                     )
//                   else if (data.quantity != null)
//                     Text(
//                       "Qty: ${data.quantity}",
//                       style: TextStyle(
//                         fontSize: 11,
//                         color: Colors.grey.shade500,
//                       ),
//                     ),
//
//                   // Location
//                   if (data.location != null && data.location!.isNotEmpty)
//                     Padding(
//                       padding: const EdgeInsets.only(top: 8.0),
//                       child: Row(
//                         children: [
//                           SvgPicture.asset(
//                             SvgIcons.location,
//                             height: 20,
//                             width: 20,
//                           ),
//                           const SizedBox(width: 8),
//                           Text(
//                             data.location!,
//                             style: const TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.bold,
//                               color: Color(0xFFAE6F29),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//
//             /// Right side - status + arrow button
//             Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 // Status container
//                 Container(
//                   width: 80,
//                   padding:
//                       const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10),
//                     gradient: _getStatusGradient(data.status),
//                   ),
//                   child: Center(
//                     child: Text(
//                       data.status ?? "Unknown",
//                       style: const TextStyle(
//                         color: Colors.black,
//                         fontSize: 12,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//                 30.hGap,
//                 CustomSvgIcons(
//                   onTap: () {
//                     // handle order tap if needed
//                   },
//                   icon: SvgIcons.view_more,
//                   height: 35,
//                   width: 35,
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// Gradient background depending on status
//   LinearGradient _getStatusGradient(String? status) {
//     if (status == "Successful") {
//       return LinearGradient(
//         colors: [
//           const Color(0x6615FF00).withOpacity(0.10),
//           Colors.white,
//         ],
//         begin: Alignment.topCenter,
//         end: Alignment.bottomCenter,
//       );
//     } else if (status == "Pending") {
//       return const LinearGradient(
//         colors: [
//           Color(0x66E5E506),
//           Colors.white,
//         ],
//         begin: Alignment.topCenter,
//         end: Alignment.bottomCenter,
//       );
//     } else if (status == "Cancelled") {
//       return LinearGradient(
//         colors: [
//           const Color(0x66FF0000).withOpacity(0.10),
//           Colors.white,
//         ],
//         begin: Alignment.topCenter,
//         end: Alignment.bottomCenter,
//       );
//     } else {
//       return const LinearGradient(
//         colors: [Colors.white, Colors.white],
//         begin: Alignment.topCenter,
//         end: Alignment.bottomCenter,
//       );
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class OrderRelatedIssuesScreen extends StatefulWidget {
  const OrderRelatedIssuesScreen({super.key});

  @override
  State<OrderRelatedIssuesScreen> createState() => _OrderRelatedIssuesScreenState();
}

class _OrderRelatedIssuesScreenState extends State<OrderRelatedIssuesScreen> {
  late String selectedType;
  late ProfileBloc profileBloc;
  List<OrderDatum> orderList = [];
  bool isLoading = true;

  /// Tab data
  final List<TabItem> tabList = [
    TabItem('All', 'All'),
    TabItem('Seva', 'DAIV_BHARATHI_PUJA'),
    TabItem('Pujari', 'PUJARI'),
    TabItem('Store', 'PRODUCT'),
    TabItem('Prasadam', 'PRASADAM'),
    TabItem('Donation', 'DONATION_CAMPAIGN'),
  ];

  @override
  void initState() {
    super.initState();
    selectedType = 'All';
    profileBloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(FetchUserOrderList());
  }
  Widget _tabShimmer() {
    return Container(
      width: 70,
      height: 35,
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  /// Filter orders based on selected type
  List<OrderDatum> _getFilteredOrders() {
    if (selectedType.toUpperCase() == 'ALL') return orderList;

    return orderList
        .where((order) =>
    order.orderItemType != null &&
        order.orderItemType!.trim().toUpperCase() ==
            selectedType.trim().toUpperCase())
        .toList();
  }

  /// Map API orderItemType -> readable label
  String _mapOrderType(String? type) {
    switch (type) {
      case "DAIV_BHARATHI_PUJA":
        return "Seva";
      case "PUJARI":
        return "Pujari";
      case "STORE":
        return "Store";
      case "PRASADAM":
        return "Prasadam";
      case "DONATION_CAMPAIGN":
        return "Donation";
      default:
        return "Unknown";
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => profileBloc,
      child: CustomScaffold(
        key: widget.key,
        backgroundColor: Colors.white,
        appBar: CustomAppBar(
          title: appLocalization.myOrder,
        ),
        body: BlocListener<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state is GetUserOrderListState) {
              isLoading = false;
              setState(() {
                orderList = state.data;
              });
            }
          },
          child: BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              return SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: isLoading
                      ? Column(
                    children: [
                      SizedBox(
                        height: 40.h,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: tabList.map((tab) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                child: _tabShimmer(),
                              );
                            }).toList(),
                          ),
                        ),
                      ),

                      SizedBox(height: 10.h),

                      // Shimmer for order cards
                      Column(
                        children: List.generate(
                          7,
                              (index) => const MyOrderCardShimmer(),
                        ),
                      ),
                    ],
                  )
                  // child: isLoading
                  //     ? Column(
                  //   children: List.generate(
                  //     5, // number of shimmer cards you want
                  //         (index) => const MyOrderCardShimmer(),
                  //   ),
                  // )

                      : Column(
                    children: [
                      // Scrollable Tabs
                      SizedBox(
                        height: 40.h,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: tabList.map((tab) {
                              return Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                                child: _buildTabButton(
                                    tab.displayName, tab.type, style),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),

                      // Orders List
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: _getFilteredOrders().isNotEmpty
                                ? _getFilteredOrders().map((order) {
                              return Column(
                                children: [
                                  MyOrderCard(
                                    data: order,
                                    mapOrderType: _mapOrderType,
                                  ),
                                  const SizedBox(height: 5),
                                ],
                              );
                            }).toList()
                                : [
                              SizedBox(
                                height: 200,
                                child: Center(
                                  child:
                                  Text(appLocalization.noOrdersFound),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildTabButton(
      String text, String type, TextStyleThemeExtension style) {
    final bool isSelected =
        selectedType.trim().toUpperCase() == type.trim().toUpperCase();

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        elevation: isSelected ? 3 : 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        side: BorderSide(
          color: isSelected ? const Color(0xffAE6F29) : Colors.grey.shade300,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      onPressed: () {
        setState(() {
          selectedType = type.trim();
        });
      },
      child: Text(
        text,
        style: style.regular12!.copyWith(
          color: isSelected ? const Color(0xffAE6F29) : Colors.black,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}

/// Tab model
class TabItem {
  final String displayName;
  final String type;
  TabItem(this.displayName, this.type);
}

/// MyOrderCard (unchanged except passing mapOrderType)
class MyOrderCard extends StatelessWidget {
  final OrderDatum data;
  final String Function(String?) mapOrderType;

  const MyOrderCard({
    super.key,
    required this.data,
    required this.mapOrderType,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.symmetric(vertical: 6.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: EdgeInsets.all(13.w),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mapOrderType(data.orderItemType),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (data.name != null)
                    Text(
                      data.name!,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  const SizedBox(height: 4),
                  if (data.description != null && data.description!.isNotEmpty)
                    Text(
                      data.description!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade500,
                      ),
                    )
                  else if (data.quantity != null)
                    Text(
                      "Qty: ${data.quantity}",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  if (data.location != null && data.location!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            SvgIcons.location,
                            height: 20,
                            width: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            data.location!,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFAE6F29),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  width: 80,
                  padding:
                  const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: _getStatusGradient(data.status),
                  ),
                  child: Center(
                    child: Text(
                      data.status ?? "Unknown",
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                30.hGap,
                CustomSvgIcons(
                  onTap: () {},
                  icon: SvgIcons.view_more,
                  height: 35,
                  width: 35,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  LinearGradient _getStatusGradient(String? status) {
    if (status == "Successful") {
      return LinearGradient(
        colors: [
          const Color(0x6615FF00).withOpacity(0.10),
          Colors.white,
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    } else if (status == "Pending") {
      return const LinearGradient(
        colors: [
          Color(0x66E5E506),
          Colors.white,
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    } else if (status == "Cancelled") {
      return LinearGradient(
        colors: [
          const Color(0x66FF0000).withOpacity(0.10),
          Colors.white,
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    } else {
      return const LinearGradient(
        colors: [Colors.white, Colors.white],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    }
  }
}
