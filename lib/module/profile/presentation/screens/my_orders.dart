import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/data/model/order_list.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../widgets/order_card.dart';
import 'bloc/edit_profile_bloc.dart';
import 'bloc/edit_profile_state.dart';


class MyOrders extends StatefulWidget {
  const MyOrders({super.key});

  @override
  State<MyOrders> createState() => _MyOrdersState();
}

class _MyOrdersState extends State<MyOrders> {
  late String selectedType;
  late ProfileBloc profileBloc;
  List<OrderDatum> orderList = [];

  final List<DataModel> dataList = [
    DataModel(
      title: 'Seva',
      subtitle1: "Nagraha Temple",
      subtitle2: 'End of adversities & diseases',
      status: 'Successful',
      location: 'Varanasi',
    ),
    DataModel(
      title: 'Pujari Booked',
      subtitle1: 'Shankar Ji (7yrs experience)',
      subtitle2: 'Satya Narayana  Puja',
      status: 'Pending',
      location: null,
    ),
    DataModel(
      title: 'Store',
      subtitle1: 'Diwali Puja Kit',
      subtitle2: 'Qty:2',
      status: 'Pending',
      location: null,
    ),
    DataModel(
      title: 'Seva',
      subtitle1: "Marudamalai",
      subtitle2: 'Love & Marriage',
      status: 'Successful',
      location: 'Varanasi',
    ),
    DataModel(
      title: 'Puja Order',
      subtitle1: "Shiva Temple",
      subtitle2: 'Cancellation Request',
      status: 'Cancelled',
      location: 'Kolkata',
    ),
  ];

  @override
  void initState() {
    super.initState();
    selectedType = 'All';
    profileBloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(FetchUserOrderList());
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
              orderList = state.data;
            }
          },
          child: Container(
            // decoration: const BoxDecoration(
            //   image: DecorationImage(
            //     image: AssetImage(AssetsPath.bg),
            //     fit: BoxFit.fill,
            //   ),
            // ),
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Column(
                  children: [
                    Container(
                      // padding: const EdgeInsets.all(1),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // All button
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedType = 'All';
                                });
                              },
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: selectedType == 'All'
                                      ? Colors.white
                                      : Colors.black,
                                  backgroundColor: selectedType == 'All'
                                      ? Colors.white
                                      : Colors.transparent,
                                  elevation: selectedType == 'All' ? 5 : 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  side: BorderSide(
                                    color: selectedType == 'All'
                                        ? Colors.white
                                        : Colors.transparent,
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    selectedType = 'All';
                                  });
                                },
                                child: TextWidget(
                                  textContent: appLocalization.all,
                                  tStyle: style.regular12!.copyWith(
                                    color: selectedType == 'All'
                                        ? Color(0xffAE6F29)
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Successful button
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedType = 'Successful';
                                });
                              },
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: selectedType == 'Successful'
                                      ? Colors.white
                                      : Colors.black,
                                  backgroundColor: selectedType == 'Successful'
                                      ? Colors.white
                                      : Colors.transparent,
                                  elevation:
                                      selectedType == 'Successful' ? 5 : 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  side: BorderSide(
                                    color: selectedType == 'Successful'
                                        ? Colors.white
                                        : Colors.transparent,
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    selectedType = 'Successful';
                                  });
                                },
                                child: TextWidget(
                                  textContent: appLocalization.successfully,
                                  tStyle: style.regular12!.copyWith(
                                    color: selectedType == 'Successful'
                                        ? Color(0xffAE6F29)
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Pending button
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedType = 'Pending';
                                });
                              },
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: selectedType == 'Pending'
                                      ? Colors.white
                                      : Colors.black,
                                  backgroundColor: selectedType == 'Pending'
                                      ? Colors.white
                                      : Colors.transparent,
                                  elevation: selectedType == 'Pending' ? 5 : 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  side: BorderSide(
                                    color: selectedType == 'Pending'
                                        ? Colors.white
                                        : Colors.transparent,
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    selectedType = 'Pending';
                                  });
                                },
                                child: TextWidget(
                                  textContent: appLocalization.pending,
                                  tStyle: style.regular12!.copyWith(
                                    color: selectedType == 'Pending'
                                        ? Color(0xffAE6F29)
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // 10.hGap,
                    // SizedBox(
                    //   height: 600.h,
                    //   child: Center(
                    //     child: Text(appLocalization.noOrdersFound),
                    //   ),
                    // ),
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(30),
                              topRight: Radius.circular(30),
                            ),
                          ),
                          child: Column(
                            children: _getFilteredOrders().map((order) {
                              return Column(
                                children: [
                                  MyOrderCard(data: order),
                                  SizedBox(height: 5),
                                ],
                              );
                            }).toList(),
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
      ),
    );
  }

  // Filter orders based on selectedType
  List<DataModel> _getFilteredOrders() {
    if (selectedType == 'All') {
      return dataList;
    } else {
      return dataList.where((order) => order.status == selectedType).toList();
    }
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:intl/intl.dart';
//
// class MyOrders extends StatefulWidget {
//   const MyOrders({super.key});
//
//   @override
//   State<MyOrders> createState() => _MyOrdersState();
// }
//
// class _MyOrdersState extends State<MyOrders> {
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
//   List<OrderDatum> _getFilteredOrders() {
//     if (selectedType == 'All') {
//       // Show all orders even if status is null
//       return orderList;
//     } else {
//       return orderList
//           .where((order) =>
//               order.status != null &&
//               order.status!.toLowerCase() == selectedType.toLowerCase())
//           .toList();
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
//             print(".............state....$state");
//             print(".............state....$state");
//             print(".............state....$state");
//             print(".............state....$state");
//             print(".............state....$state");
//             if (state is GetUserOrderListState) {
//               isLoading = false;
//               setState(() {
//                 orderList = state.data;
//               });
//               _getFilteredOrders();
//             }
//           },
//           child: BlocBuilder<ProfileBloc, ProfileState>(
//             builder: (context, state) {
//               return SafeArea(
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 10.w),
//                   child: isLoading
//                       ? CircularProgressIndicator()
//                       : Column(
//                           children: [
//                             // Tab Buttons
//                             Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(10),
//                                 color: Colors.white,
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   _buildTabButton(
//                                       appLocalization.all, 'All', style),
//                                   _buildTabButton(appLocalization.successfully,
//                                       'Successful', style),
//                                   _buildTabButton(appLocalization.pending,
//                                       'Pending', style),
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
//                                               ),
//                                               SizedBox(height: 5),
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
//   Widget _buildTabButton(
//       String text, String type, TextStyleThemeExtension style) {
//     final bool isSelected = selectedType == type;
//
//     return Expanded(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 4.0),
//         child: ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             foregroundColor: isSelected ? Colors.white : Colors.black,
//             backgroundColor: isSelected ? Colors.white : Colors.transparent,
//             elevation: isSelected ? 5 : 0,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(10),
//             ),
//             side: BorderSide(
//               color: isSelected ? Colors.white : Colors.transparent,
//             ),
//           ),
//           onPressed: () {
//             setState(() {
//               selectedType = type;
//             });
//           },
//           child: Text(
//             text,
//             style: style.regular12!.copyWith(
//               color: isSelected ? Color(0xffAE6F29) : Colors.black,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class MyOrderCard extends StatelessWidget {
//   final OrderDatum data;
//
//   const MyOrderCard({super.key, required this.data});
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
//                   // Title (order type like "Seva" / "Store" / "Donation")
//                   Text(
//                     data.orderItemType ?? "Unknown",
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
//                     // handleOrderTap(context, data.status);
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
//           const Color(0x6615FF00).withOpacity(0.10), // Green fade
//           Colors.white,
//         ],
//         begin: Alignment.topCenter,
//         end: Alignment.bottomCenter,
//       );
//     } else if (status == "Pending") {
//       return const LinearGradient(
//         colors: [
//           Color(0x66E5E506), // Yellow fade
//           Colors.white,
//         ],
//         begin: Alignment.topCenter,
//         end: Alignment.bottomCenter,
//       );
//     } else if (status == "Cancelled") {
//       return LinearGradient(
//         colors: [
//           const Color(0x66FF0000).withOpacity(0.10), // Red fade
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
