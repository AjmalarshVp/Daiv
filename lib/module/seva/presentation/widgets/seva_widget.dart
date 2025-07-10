import 'package:daiv/module/seva/data/seva_model.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class SevaModuleWidget extends StatelessWidget {
  final Content item;
  final String selectedItemId;
  final ValueChanged<String> onSelectionChange;

  const SevaModuleWidget({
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
                item.thumbnailUrl ?? '',
                width: 40,
                height: 40,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return const Center(
                      child: SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator()));
                },
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                item.itemName ?? '',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF363B4B),
                ),
              ),
            ),
            Radio<String>(
              value: item.itemId.toString(),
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
