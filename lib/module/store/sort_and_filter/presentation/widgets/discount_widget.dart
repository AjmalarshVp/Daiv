import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DiscountWidget extends StatelessWidget {
  DiscountWidget({
    super.key,
    required this.selectedDiscount,
  });

  final ValueNotifier<int> selectedDiscount;

  final List<int> discount = [50, 40, 30, 20, 10];

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final themeData = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 15.0),
          child: TextWidget(
              textContent: "Discounts",
              tStyle:
                  themeData.extension<TextStyleThemeExtension>()!.medium16!),
        ),
        12.hGap,
        ListView.builder(
            shrinkWrap: true,
            itemCount: discount.length,
            itemBuilder: (context, index) {
              return Row(
                children: [
                  ValueListenableBuilder<int>(
                      valueListenable: selectedDiscount,
                      builder: (context, value, _) {
                        return Checkbox(
                          value: value == discount[index],
                          activeColor: themeData.primaryColor,
                          side: BorderSide(
                            color: (value == discount[index])
                                ? themeData.primaryColor
                                : themeData
                                    .extension<CustomColors>()!
                                    .grayColors
                                    .primary!, // Set the border color here
                          ),
                          onChanged: (val) {
                            selectedDiscount.value = discount[index];
                          },
                        );
                      }),
                  TextWidget(
                      textContent: '${discount[index]}% Above',
                      tStyle: themeData
                          .extension<TextStyleThemeExtension>()!
                          .regular14!),
                ],
              );
            }),
      ],
    );
  }
}
