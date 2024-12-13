import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';

class PanchangDropdownWidget extends StatelessWidget {
  final List<String> items;
  final String? selectedItem;
  final Function(String?)? onChanged;
  final String label;
  PanchangDropdownWidget({
    super.key,
    required this.items,
    this.selectedItem,
    this.onChanged,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
          textContent: label,
          tStyle: style.bold16!.copyWith(
            color: Colors.black,
          ),
        ),
        8.hGap,
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButton<String>(
            value: selectedItem,
            onChanged: onChanged,
            isExpanded: true,
            hint: Text("$label"),
            items: items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(item),
              );
            }).toList(),
            underline: SizedBox(),
          ),
        ),
      ],
    );
  }
}
