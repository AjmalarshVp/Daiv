import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../utils/common_widgets/custom_button.dart';

class PujaOrderDetailScreen extends StatelessWidget {
  const PujaOrderDetailScreen({super.key});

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Puja Info Card
                _buildPujaInfoCard(),
                20.hGap,

                // Point of Contact
                _buildPointOfContact(),
                20.hGap,

                // Order Status
                _buildOrderStatus(),
                20.hGap,

                // Shipping Address
                _buildShippingAddress(),
                20.hGap,

                // User Details
                _buildUserDetails(),
                20.hGap,

                // Call and Booking Button
                _buildCallAndBookingButton(),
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
                _buildDownloadInvoiceButton(context),
                30.hGap,
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Puja Info Card with circular image
  Widget _buildPujaInfoCard() {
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
                'https://via.placeholder.com/80',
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
                const Text(
                  'Ganpati Puja',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF2C2C39),
                  ),
                ),
                4.hGap,
                _buildInfoRow('Total Amount Paid:', '₹1999'),
                2.hGap,
                _buildInfoRow('Number of Attendees:', '1'),
                2.hGap,
                _buildInfoRow('Puja Date:', '26 Jan, 25, 2026'),
                2.hGap,
                _buildInfoRow('Puja Type:', 'Online'),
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
  Widget _buildPointOfContact() {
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
              // Logo
              // Container(
              //   width: 50,
              //   height: 50,
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(8),
              //     gradient: const LinearGradient(
              //       colors: [Color(0xFF4A90E2), Color(0xFF50C878)],
              //       begin: Alignment.topLeft,
              //       end: Alignment.bottomRight,
              //     ),
              //   ),
              //   child: const Center(
              //     child: Text(
              //       'PS',
              //       style: TextStyle(
              //         fontSize: 20,
              //         fontWeight: FontWeight.bold,
              //         color: Colors.white,
              //       ),
              //     ),
              //   ),
              // ),
              12.wGap,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Jain Mandir/Jain Temple / Channel',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF020101),
                      ),
                    ),
                    4.hGap,
                    const Text(
                      'https://www.youtube.com/dasasdaasas',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF8C5E26),
                        decoration: TextDecoration.underline,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    4.hGap,
                    const Text(
                      'For any Questions, Contact Daiv: 9605904357',
                      style: TextStyle(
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
  Widget _buildOrderStatus() {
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
        _buildStatusItem('Booking Accepted', 'Date:25-01-2025', true, false),
        _buildStatusItem('Puja Completed', 'Date:25-01-2025', true, false),
        _buildStatusItem('Prasadam Dispatched', '', false, false),
        _buildStatusItem('Prasadam Delivered', '', false, true),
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
  Widget _buildShippingAddress() {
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
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'A-330/2, Greenfield apartments - Whitefield,',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Bengaluru - Karnataka, India - 560066',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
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
  Widget _buildUserDetails() {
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
        _buildUserCard(
          '1. Name: Somewhere/Srinivas',
          '   Gotra: Shivpanna',
          '   Nakshatra: Anuradha',
          '   Rashi: Jyestha',
        ),
        _buildUserCard(
          '2. Name: Somewhere/Srinivas',
          '   Gotra: Shivpanna',
          '   Nakshatra: Anuradha',
          '   Rashi: Jyestha',
        ),
        _buildUserCard(
          '3. Name: Somewhere/Srinivas',
          '   Gotra: Shivpanna',
          '   Rashi: Jyestha',
          '   Nakshatra: Anuradha',
        ),
      ],
    );
  }

  Widget _buildUserCard(String name, String gotra, String dob, String nakshatra,
      [String? rashi, String? birthPlace]) {
    return Container(
      padding: const EdgeInsets.all(12),
      // decoration: BoxDecoration(
      //   color: Colors.white,
      //   borderRadius: BorderRadius.circular(12),
      //   border: Border.all(color: const Color(0xFFE0E0E0)),
      // ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name,
              style:
                  const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
          4.hGap,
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
  Widget _buildCallAndBookingButton() {
    return Container(
      width: 170,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFAE6F29), width: 1),
      ),
      child: ElevatedButton(
        onPressed: () {
          // Call and booking action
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
  Widget _buildDownloadInvoiceButton(BuildContext context) {
    return CommonElevatedButton(
      width: MediaQuery.of(context).size.width,
      onPressed: () {
        // Download invoice action
      },
      label: 'Download Invoice',
    );
  }
}
