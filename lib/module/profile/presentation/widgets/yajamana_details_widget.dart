import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../screens/arguments/pujari_order_details_args.dart';

class YajamanaDetailsWidget extends StatelessWidget {
  final List<YajamanaDetail> details;

  const YajamanaDetailsWidget({
    super.key,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: details.asMap().entries.map((entry) {
        int index = entry.key;
        YajamanaDetail detail = entry.value;

        return Padding(
          padding:
              EdgeInsets.only(bottom: index == details.length - 1 ? 0 : 6.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${index + 1}. ',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: "Manrope",
                  color: Colors.black,
                ),
              ),
              Expanded(
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '${detail.label}: ',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: "Manrope",
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: detail.value,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: "Manrope",
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
