import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart'; // Assuming SvgIcons is imported from here

class AddedAddressWidget extends StatefulWidget {
  final String name;
  final String addressLine1;
  final String addressLine2;
  final String mobno;

  const AddedAddressWidget({super.key,
    required this.name, required this.addressLine1, required this.addressLine2, required this.mobno});

  @override
  AddedAddressWidgetState createState() => AddedAddressWidgetState();
}

class AddedAddressWidgetState extends State<AddedAddressWidget> {
  bool isDeleted = false;

  void deleteAddress() {
    setState(() {
      isDeleted = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isDeleted) {
      return const SizedBox();
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: 311,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.grey[300],
          border: Border.all(
            width: 2.0,
            color: Colors.transparent,
          ),
        ),
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Text(
                  widget.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                  },
                  child: SvgPicture.asset(
                    SvgIcons.editIcon,
                    width: 20,
                    height: 20,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.addressLine1,
                  style: const TextStyle(fontSize: 14),
                ),
                 Text(
                    widget.addressLine2,
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Row with Delete Icon
            Row(
              mainAxisAlignment: MainAxisAlignment.start, // Aligns the text to the left
              children: [
                // Text widget for 'Mob no :'
                const Text(
                  'Mob no :',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 8), // Adds a small gap between the first and second text
                // Text widget for the mobile number
                Text(
                  widget.mobno,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: deleteAddress,
                  child: SvgPicture.asset(
                    SvgIcons.deleteIcon,
                    width: 20,
                    height: 20,
                  ),
                ),
              ],
            )

          ],
        ),
      ),
    );
  }
}
