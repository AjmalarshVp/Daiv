import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_state.dart';
import 'package:daiv/module/tax_invoice/seva_invoice.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SevaDetailsPage extends StatefulWidget {
  const SevaDetailsPage({super.key, required this.orderId});

  final int orderId;

  @override
  State<SevaDetailsPage> createState() => _SevaDetailsPageState();
}

class _SevaDetailsPageState extends State<SevaDetailsPage> {
  late ProfileBloc profileBloc;

  @override
  void initState() {
    profileBloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(FetchSevaOrderDetails(id: widget.orderId));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return BlocProvider(
      create: (_) => profileBloc,
      child: CustomScaffold(
        appBar: AppBar(
          title: const Text("Order Detail"),
        ),
        body: SafeArea(
          child: BlocBuilder<ProfileBloc, ProfileState>(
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
                      Row(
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
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        temple?.templeName ?? '',
                        style: style.bold22!.copyWith(
                          fontFamily: "Headings",
                        ),
                      ),
                      10.hGap,
                      Text(
                        temple?.sevaName ?? '',
                        style: style.bold18!.copyWith(
                          fontFamily: "Headings",
                        ),
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 6,
                              spreadRadius: 1,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Text(
                          "End of adversities & diseases",
                          style: style.bold12!,
                        ),
                      ),
                      24.hGap,
                      Column(
                        children: [
                          _statusTile(
                              "Seva Booked",
                              statuses[1].date != null
                                  ? "Date: ${statuses.first.date?.day ?? ''}/${statuses.first.date?.month ?? ''}/${statuses.first.date?.year ?? ''}"
                                  : "",
                              statuses.any((test) =>
                                  test.status == 'RECEIVED' &&
                                  test.date != null),
                              false),
                          _statusTile(
                              "Seva Accepted",
                              statuses[1].date != null
                                  ? "Date: ${statuses[1].date?.day ?? ''}/${statuses[1].date?.month ?? ''}/${statuses[1].date?.year ?? ''}"
                                  : "",
                              statuses.any((test) =>
                                  test.status == 'ACCEPTED' &&
                                  test.date != null),
                              false),
                          _statusTile(
                              "Seva Completed",
                              statuses[1].date != null
                                  ? "Date: ${statuses[2].date?.day ?? ''}/${statuses[2].date?.month ?? ''}/${statuses[2].date?.year ?? ''}"
                                  : "",
                              statuses.any((test) =>
                                  test.status == 'COMPLETED' &&
                                  test.date != null),
                              false),
                          _statusTile(
                              "Video sent",
                              "Watch Video",
                              statuses.any((test) =>
                                  test.status == 'VIDEO_SENT' &&
                                  test.date != null),
                              statuses.length == 4),
                          if (statuses.length != 4)
                            _statusTile(
                                "Rejected",
                                statuses[1].date != null
                                    ? "Date: ${statuses[4].date?.day ?? ''}/${statuses[4].date?.month ?? ''}/${statuses[4].date?.year ?? ''}"
                                    : "",
                                statuses.any((test) =>
                                    test.status == 'CANCELLED' &&
                                    test.date != null),
                                statuses.length == 5),
                        ],
                      ),
                      20.hGap,
                      Text("Seva Details",
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      10.hGap,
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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ...List.generate(
                              participants.length,
                              (index) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 5.0),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${index + 1}. ",
                                        style: const TextStyle(
                                            fontSize: 14, height: 1.4),
                                      ),
                                      Text(
                                        "Name: ${participants.first.name}\n"
                                        "Gotra: ${participants.first.gotra}\n"
                                        "Rashi: ${participants.first.rashi}\n"
                                        "Nakshatra: ${participants.first.nakshatra}",
                                        style: const TextStyle(
                                            fontSize: 14, height: 1.4),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            const Text(
                              "Contact - 9608904357",
                              style: TextStyle(fontSize: 14, height: 1.4),
                            )
                          ],
                        ),
                      ),
                      20.hGap,
                      Text("Billing",
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w600)),
                      10.hGap,
                      Card(
                        margin: EdgeInsets.zero,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              _billingRow("Item Total", order.itemTotal),
                              _billingRow("Tax", order.tax),
                              _billingRow(
                                  "Saving using Mudras", -order.mudraSavings!),
                              _billingRow("Platform Fee", order.platformFee),
                              const Divider(),
                              _billingRow("Total Amount", order.totalAmount,
                                  bold: true),
                            ],
                          ),
                        ),
                      ),
                      20.hGap,
                      CommonElevatedButton(
                        label: 'Download Receipt',
                        onPressed: () async {
                          final pdf =
                              await generateSevaPdf(state.sevaDetails.invoice);
                          await saveSevaPdfToDownloads(pdf).then((onValue) {
                            if (onValue) {
                              CustomSnackBar(
                                      message: 'Invoice Download',
                                      context: context)
                                  .showSuccess();
                            } else {
                              CustomSnackBar(message: 'Error', context: context)
                                  .showSuccess();
                            }
                          });
                        },
                      ),
                    ],
                  ),
                );
              } else if (state is SevaDetailsError) {
                return const Center(child: Text("Error: ${"error"}"));
              }
              return const SizedBox();
            },
          ),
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
                height: 40, // adjust for spacing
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
