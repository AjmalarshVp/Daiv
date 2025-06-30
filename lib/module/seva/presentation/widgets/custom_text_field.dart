import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final bool isRequired;
  final TextInputType keyboardType;
  final int? maxLength;
  final String? Function(String?)? validator;
  final TextEditingController? controller;

  CustomTextField({
    required this.label,
    this.isRequired = false,
    this.keyboardType = TextInputType.text,
    this.maxLength,
    this.validator,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        // RichText(
        //   text: TextSpan(
        //     text: label,
        //     style: const TextStyle(
        //       fontSize: 15,
        //       fontWeight: FontWeight.w600,
        //       color: Colors.black,
        //
        //     ),
        //     children: [
        //       if (isRequired)
        //         TextSpan(
        //           text: '*',
        //           style: TextStyle(
        //             color: Colors.black,
        //             fontWeight: FontWeight.w500,
        //           ),
        //         ),
        //     ],
        //   ),
        // ),
        SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLength: maxLength,
          decoration: InputDecoration(
            labelText: "Enter Pincode",
            labelStyle:
                const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding: EdgeInsets.symmetric(
              vertical: 0.0,
              horizontal: 10.0,
            ),
            counterText: "",
          ),
          validator: validator,
        ),
        SizedBox(height: 10),
      ],
    );
  }
}

class PhoneNumberField extends StatefulWidget {
  final String label;
  final bool isRequired;
  final TextInputType keyboardType;
  final String? Function(String?) validator;

  PhoneNumberField({
    required this.label,
    required this.isRequired,
    required this.keyboardType,
    required this.validator,
  });

  @override
  _PhoneNumberFieldState createState() => _PhoneNumberFieldState();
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
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            children: [
              if (widget.isRequired)
                TextSpan(
                  text: '*',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
        SizedBox(height: 8),
        TextFormField(
          keyboardType: widget.keyboardType,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.blue),
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding:
                EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 8.0, right: 4.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomSvgIcons(icon: SvgIcons.flagIndia),
                  SizedBox(width: 8),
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
                    underline: SizedBox(),
                  ),
                ],
              ),
            ),
            prefixIconConstraints: BoxConstraints(
              minWidth: 100,
            ),
          ),
          validator: widget.validator,
        ),
      ],
    );
  }
}
