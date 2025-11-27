import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class DropdownMenuItemContent extends StatelessWidget {
  final String text;
  final bool isSelected;
  final ValueChanged<String> onSelect;

  const DropdownMenuItemContent({
    Key? key,
    required this.text,
    required this.isSelected,
    required this.onSelect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onSelect(text),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        decoration: BoxDecoration(
          // color: isSelected
          //     ? const Color(0xFFCD9738).withOpacity(0.2)
          //     : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          // border: isSelected
          //     ? Border.all(color: const Color(0xFFCD9738), width: 2)
          //     : Border.all(color: Colors.grey.shade300, width: 1),
        ),
        child: Row(
          children: [
            Container(
              height: 18,
              width: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: isSelected
                    ? Border.all(color: const Color(0xFFCD9738), width: 2)
                    : Border.all(
                        color: Colors.black,
                      ),
              ),
              child: Icon(
                isSelected ? Icons.circle : null,
                color: isSelected ? const Color(0xFFCD9738) : Colors.grey,
                size: 10.w,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                    fontFamily: "Manrope"),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
