import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/assets_path.dart';

class PhoneNumberField extends StatefulWidget {
  final String label;
  final bool isRequired;
  final TextInputType keyboardType;
  final String? Function(String?) validator;
  final TextEditingController controller;

  const PhoneNumberField(
      {super.key,
      required this.label,
      required this.isRequired,
      required this.keyboardType,
      required this.validator,
      required this.controller});

  @override
  State<PhoneNumberField> createState() => _PhoneNumberFieldState();
}

class _PhoneNumberFieldState extends State<PhoneNumberField> {
  String selectedCountryCode = '+91';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: widget.label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
            children: [
              if (widget.isRequired)
                const TextSpan(
                  text: '*',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding:
                const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 8.0, right: 4.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    AssetsPath.flag, // Path to the image asset
                    width: 24, // Set appropriate width
                    height: 24, // Set appropriate height
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(width: 8),
                  DropdownButton<String>(
                    value: selectedCountryCode,
                    items: ['+1', '+91', '+44', '+61', '+81']
                        .map((code) => DropdownMenuItem<String>(
                              value: code,
                              child: Text(code),
                            ))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          selectedCountryCode = value;
                        });
                      }
                    },
                    underline: const SizedBox(), // Remove underline
                  ),
                ],
              ),
            ),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 100,
            ),
          ),
          validator: widget.validator,
        ),
      ],
    );
  }
}
