import 'package:daiv/module/seva/data/seva_model.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';

class SevaModuleWidget extends StatelessWidget {
  final Content item;
  final bool isSelected;
  final ValueChanged<bool> onSelectionChange;

  const SevaModuleWidget({
    super.key,
    required this.item,
    required this.isSelected,
    required this.onSelectionChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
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
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              item.itemName ?? '',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF363B4B),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              onSelectionChange(!isSelected);
            },
            child: CustomSvgIcons(
              width: 24,
              height: 24,
              icon: isSelected ? SvgIcons.uncheckedIcon : SvgIcons.checkedIcon,
            ),
          ),
        ],
      ),
    );
  }
}
