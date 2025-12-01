import 'package:daiv/module/profile/data/model/product_order_details.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_state.dart';
import 'package:daiv/module/tax_invoice/product_tax_screen.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../common_import.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../data/domain/profile_repository_impl.dart';

class ProductDetailsPage extends StatefulWidget {
  const ProductDetailsPage({super.key, required this.orderId});

  final int orderId;

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  late ProfileBloc profileBloc;
  ProductList? product;

  @override
  void initState() {
    profileBloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(FetchProductOrderDetails(id: widget.orderId));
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
        body: SafeArea(
          child: BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              if (state is ProductFeedBackAdded) {
                if (state.feedbackStatus) {
                  profileBloc.add(FetchProductOrderDetails(id: widget.orderId));
                  CustomSnackBar(
                    message: 'Thank you for your review!',
                    context: context,
                  ).showSuccess();
                } else {
                  CustomSnackBar(
                    message: 'Please try again!',
                    context: context,
                  ).showError();
                }
              }
              if (state is ProductDetailsLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is ProductDetailsLoaded) {
                final order = state.details;

                final productDetails = order.productList;
                final statuses = order.orderStatuses ?? [];
                product = productDetails?.first;
                // final participants = order.sevaParticipants ?? [];

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...List.generate(productDetails?.length ?? 0, (indx) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 120,
                                height: 120,
                                child: Image.network(
                                  productDetails?[indx].image ?? "",
                                  width: 190,
                                  height: 90,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                width: 235.w,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        productDetails?[indx].productName ?? '',
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.bold)),
                                    5.hGap,
                                    Text(
                                        'Quantity: ${productDetails?[indx].quantity}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall),
                                    5.hGap,
                                    Row(
                                      children: [
                                        Text(
                                            'Rating: ${productDetails?[indx].rating}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall),
                                        5.wGap,
                                        CustomSvgIcons(
                                          icon: SvgIcons.starIcon,
                                        ),
                                      ],
                                    ),
                                    5.hGap,
                                    Text('Rate: ${productDetails?[indx].price}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall),
                                    5.hGap,
                                    Text(
                                        "Order ID: '${productDetails?[indx].orderId ?? ""}"),
                                  ],
                                ),
                              )
                            ],
                          ),
                        );
                      }),
                      const SizedBox(height: 16),
                      Text(
                          "Date: ${DateFormat("dd MMMM yyyy").format(state.details.orderDate ?? DateTime.now())}"),
                      const Text("Time: 7:30 AM"),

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
                        statuses.isNotEmpty &&
                                state.details.deliveryDate != null
                            ? DateFormat("dd MMMM yyyy")
                                .format(state.details.deliveryDate)
                            : "-",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 20),

                      Column(
                        children: [
                          _statusTile(
                              "Order Placed",
                              "Date: ${DateFormat("dd MMMM yyyy").format(statuses.first.createdAt ?? DateTime.now())}",
                              statuses.first.createdAt != null,
                              false),
                          _statusTile("Shipped", "On the way ",
                              statuses[1].createdAt != null, false),
                          _statusTile("Out for delivery", "",
                              statuses[2].createdAt != null, false),
                          _statusTile("Delivered", "",
                              statuses[3].createdAt != null, true),
                          // last one
                        ],
                      ),

                      const SizedBox(height: 20),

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
                          children: [
                            Text(
                                '${state.details.address?.addressLine2}, ${state.details.address?.addressLine1}, ${state.details.address?.city}, ${state.details.address?.state}, ${state.details.address?.country}, ${state.details.address?.pinCode} '),
                            Text(
                                "Contact - ${state.details.address?.phoneNumber}"),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(
                                    color: Color(0xFFF4A300), width: 1.5),
                                // orange border
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                      12), // rounded corners
                                ),
                                backgroundColor: Colors.white,
                                // white background
                                shadowColor: Colors.black26,
                                elevation: 3,
                                // adds shadow
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                              ),
                              onPressed: () {
                                _showRatingDialog(context);
                              },
                              child: const Text(
                                "Rate the Product",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.black, // black text
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(
                                    color: Color(0xFFF4A300), width: 1.5),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                backgroundColor: Colors.white,
                                shadowColor: Colors.black26,
                                elevation: 3,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                              ),
                              onPressed: () {
                                context.push(Routes.reportIssueScreen);
                              },
                              child: const Text(
                                "Chat with us",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.black,
                                ),
                              ),
                            ),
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

                      const SizedBox(height: 20),
                      CommonElevatedButton(
                        label: 'Download Receipt',
                        onPressed: () async {
                          final pdf =
                              await generateProductPdf(state.details.invoices);
                          await saveProductPdfToDownloads(pdf).then((onValue) {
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

  void _showRatingDialog(BuildContext context) {
    int selectedRating = 0;
    final TextEditingController reviewController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Close button
                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          icon: const Icon(Icons.close, color: Colors.grey),
                          onPressed: () => Navigator.pop(dialogContext),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Star Rating
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (index) {
                          return GestureDetector(
                            onTap: () {
                              setDialogState(() {
                                selectedRating = index + 1;
                              });
                            },
                            child: Icon(
                              Icons.star,
                              size: 48,
                              color: index < selectedRating
                                  ? const Color(0xFFF4A300)
                                  : Colors.grey.shade300,
                            ),
                          );
                        }),
                      ),

                      const SizedBox(height: 16),

                      // Prompt message
                      const Text(
                        "Please rate us according to your experience.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Review section
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Write a Review :",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Text field with character count
                      Stack(
                        children: [
                          TextField(
                            controller: reviewController,
                            maxLines: 4,
                            maxLength: 300,
                            decoration: InputDecoration(
                              hintText: "Write your review here...",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide:
                                    const BorderSide(color: Color(0xFFF4A300)),
                              ),
                              counterText: "",
                              contentPadding: const EdgeInsets.all(12),
                            ),
                            onChanged: (value) {
                              setDialogState(() {});
                            },
                          ),
                          Positioned(
                            bottom: 8,
                            right: 8,
                            child: Text(
                              "${reviewController.text.length}/300",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Submit button
                      CommonElevatedButton(
                        label: "Submit",
                        onPressed: () async {
                          if (selectedRating == 0) {
                            CustomSnackBar(
                              message: 'Please select a rating',
                              context: context,
                            ).showError();
                            return;
                          }
                          FeedbackProductQuery? query = FeedbackProductQuery(
                              productId: product?.productId,
                              productType: product?.productType ?? "",
                              comments: reviewController.text,
                              raiting: selectedRating);

                          // Handle submit logic here
                          // You can add API call to submit rating and review
                          profileBloc.add(FeedBackEvent(item: query));
                          context.pop();
                          // CustomSnackBar(
                          //   message: 'Thank you for your review!',
                          //   context: context,
                          // ).showSuccess();
                        },
                      ),
                      // SizedBox(
                      //   width: double.infinity,
                      //   child: ElevatedButton(
                      //     style: ElevatedButton.styleFrom(
                      //       backgroundColor: const Color(0xFFF4A300),
                      //       shape: RoundedRectangleBorder(
                      //         borderRadius: BorderRadius.circular(12),
                      //       ),
                      //       padding: const EdgeInsets.symmetric(vertical: 16),
                      //       elevation: 0,
                      //     ),
                      //     onPressed: () {
                      //       if (selectedRating == 0) {
                      //         CustomSnackBar(
                      //           message: 'Please select a rating',
                      //           context: context,
                      //         ).showError();
                      //         return;
                      //       }
                      //
                      //       // Handle submit logic here
                      //       // You can add API call to submit rating and review
                      //
                      //       Navigator.pop(dialogContext);
                      //       CustomSnackBar(
                      //         message: 'Thank you for your review!',
                      //         context: context,
                      //       ).showSuccess();
                      //     },
                      //     child: const Text(
                      //       "Submit",
                      //       style: TextStyle(
                      //         color: Colors.white,
                      //         fontSize: 18,
                      //         fontWeight: FontWeight.bold,
                      //       ),
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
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
              width: 28,
              height: 28,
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
