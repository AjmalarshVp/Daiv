import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/data/model/puja_order_detail.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_state.dart';
import 'package:daiv/module/tax_invoice/seva_invoice.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../utils/common_widgets/custom_button.dart';

class PujaOrderDetailScreen extends StatefulWidget {
  const PujaOrderDetailScreen({super.key, required this.orderId});

  final int orderId;

  @override
  State<PujaOrderDetailScreen> createState() => _PujaOrderDetailScreenState();
}

class _PujaOrderDetailScreenState extends State<PujaOrderDetailScreen> {
  late ProfileBloc profileBloc;

  @override
  void initState() {
    profileBloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(GetBookedPujaDetails(id: widget.orderId));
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
    final style = theme.extension<TextStyleThemeExtension>();

    return CustomScaffold(
      appBar: CustomAppBar(
          title: "Puja Details",
          leadingWidth: 70, // Added padding to back button
          titleStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          )),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: BlocProvider(
              create: (context) => profileBloc,
              child: BlocConsumer<ProfileBloc, ProfileState>(
                buildWhen: (pre, cur) {
                  return (cur is BookedPujaDetailState);
                },
                listenWhen: (pre, cur) {
                  return (cur is CancelBookedPujaState);
                },
                listener: (context, state) {
                  if (state is CancelBookedPujaState) {
                    if (state.pujaStatus) {
                      CustomSnackBar(
                              message: 'Booking cancelled', context: context)
                          .showSuccess();
                      profileBloc.add(GetBookedPujaDetails(id: widget.orderId));
                    } else {
                      CustomSnackBar(message: 'Not cancelled', context: context)
                          .showWarning();
                    }
                  }
                },
                builder: (context, state) {
                  if (state is BookedPujaDetailState) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Puja Info Card
                        _buildPujaInfoCard(state.pujaDetails),
                        20.hGap,

                        // Point of Contact
                        _buildPointOfContact(state.pujaDetails),
                        20.hGap,

                        // Order Status
                        _buildOrderStatus(state.pujaDetails),
                        20.hGap,

                        // Shipping Address
                        if (state.pujaDetails.bookingAddress != null &&
                            state.pujaDetails.bookingAddress != '')
                          _buildShippingAddress(state.pujaDetails),
                        20.hGap,

                        // User Details
                        _buildUserDetails(state.pujaDetails),
                        20.hGap,

                        if (!state.pujaDetails.cancelled &&
                            !(state.pujaDetails.specialPujaBookingStatues?[1]
                                    .currentStatus ??
                                true))
                          _buildCallAndBookingButton(state.pujaDetails),
                        16.hGap,

                        const Center(
                          child: Text(
                            'If you Cancel, You will receive Refund in next 10-15 days',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF2C2C39),
                            ),
                          ),
                        ),
                        30.hGap,

                        // Download Invoice Button
                        if (!state.pujaDetails.cancelled)
                          _buildDownloadInvoiceButton(
                              context, state.pujaDetails.invoiceData),
                        30.hGap,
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

  Widget _buildPujaInfoCard(PujaOrderDetails data) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Circular Puja Image
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFE0E0E0), width: 1),
            ),
            child: ClipOval(
              child: Image.network(
                data.pujaThumbnail ?? '',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.temple_hindu,
                    size: 40,
                    color: Colors.orange),
              ),
            ),
          ),
          16.wGap,

          // Puja Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.pujaTitle ?? '',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF2C2C39),
                  ),
                ),
                4.hGap,
                _buildInfoRow('Booked on:',
                    '${data.bookingDate?.day}/${data.bookingDate?.month}/${data.bookingDate?.year}'),
                2.hGap,
                _buildInfoRow('Total Amount Paid:', '₹${data.paidAmount}'),
                2.hGap,
                _buildInfoRow(
                    'Number of Attendees:', '${data.attendees?.length}'),
                2.hGap,
                _buildInfoRow('Puja Date:',
                    '${data.pujaStartDate?.day} ${_monthName(data.pujaStartDate?.month ?? 0)} ${data.pujaStartDate?.year}'),
                2.hGap,
                _buildInfoRow('Puja Type:', '${data.pujaType}'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Color(0xFF2C2C39),
          ),
        ),
        4.wGap,
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Color(0xFF2C2C39),
          ),
        ),
      ],
    );
  }

  // Point of Contact
  Widget _buildPointOfContact(PujaOrderDetails data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Point of Contact',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        12.hGap,
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFFFFFFF)),
          ),
          child: Row(
            children: [
              12.wGap,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.pujaTitle ?? '',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF020101),
                      ),
                    ),
                    4.hGap,
                    GestureDetector(
                      onTap: () async {
                        final whatsappUrl = data.whatsappLink ?? '';
                        if (whatsappUrl.isNotEmpty) {
                          final uri = Uri.parse(whatsappUrl);
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(uri, mode: LaunchMode.externalApplication);
                          } else {
                            if (context.mounted) {
                              CustomSnackBar(
                                message: 'Could not open WhatsApp link',
                                context: context,
                              ).showWarning();
                            }
                          }
                        }
                      },
                      child: Text(
                        data.whatsappLink ?? '',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF8C5E26),
                          decoration: TextDecoration.underline,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    4.hGap,
                    Text(
                      'For any Questions, Contact Daiv: ${data.daivContactNumber}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF020101),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Order Status
  Widget _buildOrderStatus(PujaOrderDetails data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Order Status',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        16.hGap,
        // _buildStatusItem('Booking Accepted', 'Date:25-01-2025', true, false),
        _buildStatusItem(
            'Booking Accepted',
            'Date:${DateFormat("dd-MM-yyyy").format(data.bookingDate ?? DateTime.now())}',
            data.specialPujaBookingStatues?.first.currentStatus ?? false,
            false),
        if (data.cancelled)
          _buildStatusItem(
              'Puja Cancelled',
              'Date:${DateFormat("dd-MM-yyyy").format(data.bookingDate ?? DateTime.now())}',
              data.specialPujaBookingStatues?[1].currentStatus ?? false,
              data.cancelled),
        if (!data.cancelled) ...[
          _buildStatusItem(
              'Puja Completed',
              'Date:${DateFormat("dd-MM-yyyy").format(data.bookingDate ?? DateTime.now())}',
              data.specialPujaBookingStatues?[1].currentStatus ?? false,
              false),
          _buildStatusItem('Prasadam Dispatched', '',
              data.specialPujaBookingStatues?[2].currentStatus ?? false, false),
          _buildStatusItem('Prasadam Delivered', '',
              data.specialPujaBookingStatues?[3].currentStatus ?? false, true),
        ]
      ],
    );
  }

  Widget _buildStatusItem(
      String title, String date, bool isCompleted, bool isLast) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                    isCompleted ? const Color(0xFF4CAF50) : Color(0xFF8D8E9F),
                border: Border.all(
                  color: isCompleted
                      ? const Color(0xFF4CAF50)
                      : const Color(0xFF8D8E9F),
                  width: 2,
                ),
              ),
              child: isCompleted
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 30,
                color: isCompleted
                    ? const Color(0xFFD19353)
                    : const Color(0xFF8D8E9F),
              ),
          ],
        ),
        12.wGap,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isCompleted ? Colors.black : const Color(0xFF8D8E9F),
                ),
              ),
              if (date.isNotEmpty)
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF666666),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  // Shipping Address
  Widget _buildShippingAddress(PujaOrderDetails data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Shipping Address*',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        12.hGap,
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFC5C5C5),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFACAEC3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.bookingAddress ?? '',
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
              ),
            ],
          ),
        ),
        12.hGap,
        const Text(
          'Prasad on the puja will be sent on this address',
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF2C2C39),
            // fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }

  // User Details
  Widget _buildUserDetails(PujaOrderDetails data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'User Details',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
        ...List.generate((data.attendees?.length ?? 0), (idx) {
          return _buildUserCard(
            '1. Name: ${data.attendees?[idx].name}',
            '    Gotra: ${data.attendees?[idx].gotra}',
            '    Nakshatra: ${data.attendees?[idx].nakshatra}',
            '    Rashi: ${data.attendees?[idx].rashi}',
          );
        })
      ],
    );
  }

  Widget _buildUserCard(String name, String gotra, String dob, String nakshatra,
      [String? rashi, String? birthPlace]) {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name,
              style:
                  const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
          2.hGap,
          Text(gotra,
              style: const TextStyle(fontSize: 12, color: Color(0xFF181822))),
          Text(dob,
              style: const TextStyle(fontSize: 12, color: Color(0xFF181822))),
          Text(nakshatra,
              style: const TextStyle(fontSize: 12, color: Color(0xFF181822))),
          if (rashi != null)
            Text(rashi,
                style: const TextStyle(fontSize: 12, color: Color(0xFF181822))),
          // if (birthPlace != null)
          //   Text(birthPlace,
          //       style: const TextStyle(fontSize: 12, color: Color(0xFF181822))),
        ],
      ),
    );
  }

  // Call and Booking Button
  Widget _buildCallAndBookingButton(PujaOrderDetails data) {
    return Container(
      width: 170,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFAE6F29), width: 1),
      ),
      child: ElevatedButton(
        onPressed: () {
          profileBloc.add(CancelPuja(id: data.bookingId ?? 0));
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFFAE6F29),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Cancel Booking',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // Download Invoice Button
  Widget _buildDownloadInvoiceButton(BuildContext context, InvoiceData data) {
    return CommonElevatedButton(
      width: MediaQuery.of(context).size.width,
      onPressed: () async {
        final pdf = await generatePujaPdf(data);
        await saveSevaPdfToDownloads(pdf).then((onValue) {
          if (onValue) {
            CustomSnackBar(message: 'Invoice Download', context: context)
                .showSuccess();
          } else {
            CustomSnackBar(message: 'Error', context: context).showSuccess();
          }
        });
      },
      label: 'Download Invoice',
    );
  }
}
