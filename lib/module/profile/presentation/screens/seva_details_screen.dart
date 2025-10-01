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
                            width: 120,
                            height: 120,
                            child: Image.network(
                              temple?.templePhoto ?? "",
                              width: 190,
                              height: 90,
                              fit: BoxFit.cover,
                            ),
                          ),
                          // SizedBox(
                          //   width: 320,
                          //   child: ClipRRect(
                          //     borderRadius: BorderRadius.circular(10),
                          //     child:
                          //   ),

                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(temple?.sevaName ?? "",
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(fontWeight: FontWeight.bold)),
                              const SizedBox(height: 4),
                              Text(temple?.templeName ?? "",
                                  style: Theme.of(context).textTheme.bodySmall),
                              const SizedBox(height: 6),
                              Text("Order ID: ${temple?.sevaOrderId ?? "-"}"),
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Delivery Date
                    Text(
                      "Delivery Date",
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      statuses.isNotEmpty
                          ? DateFormat("dd MMMM yyyy")
                          .format(statuses.first.date ?? DateTime.now())
                          : "-",
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue),
                    ),
                    const SizedBox(height: 20),

                    // Booking Status Timeline
                    Column(
                      children: statuses.map((status) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.check_circle, color: Colors.green),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(status.status ?? "-",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600)),
                                if (status.date != null)
                                  Text(DateFormat("dd/MM/yyyy")
                                      .format(status.date!)),
                              ],
                            )
                          ],
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 20),

                    // Location (mock for now)
                    Text("Location",
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                              "A-416/2, Greenfield Apartments , Whitfield, Bengaluru, Karnataka - 560102"),
                          Text("Contact - 9608904357"),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Buttons
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                              onPressed: () {}, child: const Text("Rate the Product")),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                              onPressed: () {}, child: const Text("Chat with us")),
                        ),
                      ],
                    ),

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

