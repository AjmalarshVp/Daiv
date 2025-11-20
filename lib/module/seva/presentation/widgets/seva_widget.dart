import 'package:daiv/module/seva/data/models/seva_model.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/shimmer/custom_shimmer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../data/models/get_deiti_id.dart';
import '../../data/models/get_temple_by_id.dart';

class SevaModuleWidget extends StatelessWidget {
  final GetTempleByIdContent item;
  final String selectedItemId;
  final ValueChanged<String> onSelectionChange;
  final bool isState;

  const SevaModuleWidget(
      {super.key,
      required this.item,
      required this.selectedItemId,
      required this.onSelectionChange,
      this.isState = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      margin: EdgeInsets.symmetric(vertical: 5.w, horizontal: 16),
      // padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: const Color(0xffFFF5EF).withOpacity(0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: isState
                  ? SvgPicture.network(item.imageUrl)
                  : Image.network(
                      item.imageUrl ?? '',
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) {
                        return Center(
                            child: ShimmerBodyWidget(
                                shimmerWidget: Container(
                          color: Colors.red,
                          height: 30,
                          width: 30,
                        )));
                      },
                    ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                item.name ?? '',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF363B4B),
                ),
              ),
            ),
            Radio<String>(
              value: item.id.toString(),
              groupValue: selectedItemId,
              fillColor: WidgetStateProperty.all(const Color(0xffCD9738)),
              onChanged: (value) {
                if (value != null) {
                  onSelectionChange(value);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class SevaDeityWidget extends StatelessWidget {
  final DietyByidContent item;
  final String selectedItemId;
  final ValueChanged<String> onSelectionChange;

  const SevaDeityWidget({
    super.key,
    required this.item,
    required this.selectedItemId,
    required this.onSelectionChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      margin: EdgeInsets.symmetric(vertical: 5.w, horizontal: 16),
      // padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: const Color(0xffFFF5EF).withOpacity(0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                item.dietyUrl ?? '',
                width: 40,
                height: 40,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return Center(
                      child: ShimmerBodyWidget(
                          shimmerWidget: Container(
                    color: Colors.red,
                    height: 30,
                    width: 30,
                  )));
                },
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                item.dietyName ?? '',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF363B4B),
                ),
              ),
            ),
            Radio<String>(
              value: item.dietyName.toString(),
              groupValue: selectedItemId,
              fillColor: WidgetStateProperty.all(const Color(0xffCD9738)),
              onChanged: (value) {
                if (value != null) {
                  onSelectionChange(value);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
