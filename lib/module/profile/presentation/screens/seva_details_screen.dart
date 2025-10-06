import 'dart:convert';

import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common_import.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../data/domain/profile_repository_impl.dart';
import 'order_deatial.dart';

import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

// Assume your OrderDetails model classes are imported here
// import 'order_details_model.dart';

class SevaDetailsPage extends StatefulWidget {
  const SevaDetailsPage({super.key});

  @override
  State<SevaDetailsPage> createState() => _SevaDetailsPageState();
}

class _SevaDetailsPageState extends State<SevaDetailsPage> {
  late ProfileBloc profileBloc;

  @override
  void initState() {
    profileBloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(FetchUserOrderDetails(id: 72));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => profileBloc,
      child: CustomScaffold(
        appBar: AppBar(
          title: const Text("Order Details"),
        ),
        body: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            if (state is SevaDetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is SevaDetailsLoaded) {
              final order = state.sevaDetails;

              final temple = order.templeDetails;
              final statuses = order.bookingStatuses ?? [];
              final participants = order.sevaParticipants ?? [];

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Temple / Seva Details
                    Padding(
                      padding: const EdgeInsets.only(top: 120),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 400,
                            height: 150,
                            child: Image.network(
                              temple?.templePhoto ?? "",
                              width: 300,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                          // SizedBox(
                          //   width: 320,
                          //   child: ClipRRect(
                          //     borderRadius: BorderRadius.circular(10),
                          //     child:
                          //   ),

                          // const SizedBox(width: 12),
                          // Column(
                          //   crossAxisAlignment: CrossAxisAlignment.start,
                          //   children: [
                          //     Text(temple?.sevaName ?? "",
                          //         style: Theme.of(context)
                          //             .textTheme
                          //             .titleMedium
                          //             ?.copyWith(fontWeight: FontWeight.bold)),
                          //     const SizedBox(height: 4),
                          //     Text(temple?.templeName ?? "",
                          //         style: Theme.of(context).textTheme.bodySmall),
                          //     const SizedBox(height: 6),
                          //     Text("Order ID: ${temple?.sevaOrderId ?? "-"}"),
                          //   ],
                          // )
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text("Shre Ayyappa Swami Temple",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                        fontFamily: "Headings",
                    ),),
                    10.hGap,
                    const Text("Darishanam Seva",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        fontFamily: "Headings",
                      ),),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white, // usually shadow works best with white background
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1), // light shadow
                            blurRadius: 6,                        // soft edges
                            spreadRadius: 1,                      // little spread
                            offset: const Offset(0, 3),           // move slightly down
                          ),
                        ],
                      ),
                      child: const Text(
                        "End of adversities & diseases",
                        style: TextStyle(fontSize: 12),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Timeline Status
                    Column(
                      children: [
                        _statusTile("Seva Booked", "Date: 07/10/2024", true, false),
                        _statusTile("Preparation Done", "On the way", true, false),
                        _statusTile("Performed", "Watch Video", false, true),
                      ],
                    ),


                    // const SizedBox(height: 20),

                    // Booking Status Timeline
                    // Column(
                    //   children: statuses.map((status) {
                    //     return Row(
                    //       crossAxisAlignment: CrossAxisAlignment.start,
                    //       children: [
                    //         const Icon(Icons.check_circle, color: Colors.green),
                    //         const SizedBox(width: 10),
                    //         Column(
                    //           crossAxisAlignment: CrossAxisAlignment.start,
                    //           children: [
                    //             Text(status.status ?? "-",
                    //                 style: const TextStyle(
                    //                     fontWeight: FontWeight.w600)),
                    //             if (status.date != null)
                    //               Text(DateFormat("dd/MM/yyyy")
                    //                   .format(status.date!)),
                    //           ],
                    //         )
                    //       ],
                    //     );
                    //   }).toList(),
                    // ),

                    const SizedBox(height: 20),

                    // Seva Details
                    Text("Seva Details",
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.shade300,
                              blurRadius: 4,
                              offset: const Offset(0, 2))
                        ],
                      ),
                      child: const Text(
                        "Yajamana Details:\n"
                            "1. Name, Gotra, Aries, NA\n"
                            "2. Name, Gotra, Capricorn, NA\n"
                            "3. Name, Gotra, Leo, NA\n"
                            "4. Name, Gotra, Leo, NA\n"
                            "5. Name, Gotra, Leo, NA\n\n"
                            "Contact - 9608904357",
                        style: TextStyle(fontSize: 14, height: 1.4),
                      ),
                    ),
                    //
                    // const SizedBox(height: 20),
                    //
                    // // Buttons
                    // Row(
                    //   children: [
                    //     Expanded(
                    //       child: OutlinedButton(
                    //         style: OutlinedButton.styleFrom(
                    //           side: const BorderSide(color: Color(0xFFF4A300), width: 1.5), // orange border
                    //           shape: RoundedRectangleBorder(
                    //             borderRadius: BorderRadius.circular(12), // rounded corners
                    //           ),
                    //           backgroundColor: Colors.white, // white background
                    //           shadowColor: Colors.black26,
                    //           elevation: 3, // adds shadow
                    //           padding: const EdgeInsets.symmetric(vertical: 16),
                    //         ),
                    //         onPressed: () {},
                    //         child: const Text(
                    //           "Rate the Product",
                    //           style: TextStyle(
                    //             fontWeight: FontWeight.bold,
                    //             fontSize: 16,
                    //             color: Colors.black, // black text
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //     const SizedBox(width: 12),
                    //     Expanded(
                    //       child: OutlinedButton(
                    //         style: OutlinedButton.styleFrom(
                    //           side: const BorderSide(color: Color(0xFFF4A300), width: 1.5),
                    //           shape: RoundedRectangleBorder(
                    //             borderRadius: BorderRadius.circular(12),
                    //           ),
                    //           backgroundColor: Colors.white,
                    //           shadowColor: Colors.black26,
                    //           elevation: 3,
                    //           padding: const EdgeInsets.symmetric(vertical: 16),
                    //         ),
                    //         onPressed: () {},
                    //         child: const Text(
                    //           "Chat with us",
                    //           style: TextStyle(
                    //             fontWeight: FontWeight.bold,
                    //             fontSize: 16,
                    //             color: Colors.black,
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //   ],
                    // ),

                    const SizedBox(height: 20),

                    // Billing Section
                    Text("Billing",
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 10),
                    Card(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            _billingRow("Item Total", order.itemTotal),
                            _billingRow("Tax", order.tax),
                            _billingRow("Saving using Mudras", -order.mudraSavings!),
                            _billingRow("Platform Fee", order.platformFee),
                            const Divider(),
                            _billingRow("Total Amount", order.totalAmount,
                                bold: true),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          backgroundColor: Colors.deepOrange),
                      onPressed: () {},
                      child: const Text("Download Receipt"),
                    )
                  ],
                ),
              );
            } else if (state is SevaDetailsError) {
              return Center(child: Text("Error: ${"error"}"));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
  Widget _statusTile(String title, String subtitle, bool isDone, bool isLast) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline Column
        Column(
          children: [
            // Circle (Green with check or Grey)
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: isDone ? Colors.green : Colors.grey,
                shape: BoxShape.circle,
              ),
              child: isDone
                  ? const Icon(Icons.check, color: Colors.white, size: 18)
                  : null,
            ),

            // Vertical line (only if not last item)
            if (!isLast)
              Container(
                width: 2,
                height: 80, // adjust for spacing
                color: Colors.orange.shade300,
              ),
          ],
        ),

        const SizedBox(width: 12),

        // Text
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isDone ? Colors.black : Colors.grey,
                fontSize: 14,
              ),
            ),
            if (subtitle.isNotEmpty)
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: isDone ? Colors.black54 : Colors.grey,
                ),
              ),
          ],
        ),
      ],
    );
  }


  Widget _billingRow(String title, num? value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: TextStyle(
                  fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
          Text(
            "₹${value?.toStringAsFixed(0) ?? "0"}",
            style: TextStyle(
                fontWeight: bold ? FontWeight.bold : FontWeight.normal),
          ),
        ],
      ),
    );
  }
}

