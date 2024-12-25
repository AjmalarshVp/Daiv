import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

enum SortByEnum { popularity, newest, highPrice, lowPrice, reviews }

class SortByWidget extends StatelessWidget {
  const SortByWidget({
    super.key,
    required this.selectedSortBy,
  });

  final ValueNotifier<SortByEnum?> selectedSortBy;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final themeData = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
            textContent: "Sort By",
            tStyle: themeData.extension<TextStyleThemeExtension>()!.medium16!),
        12.hGap,
        Wrap(
          spacing: 10,
          runSpacing: 15,
          children: List<Widget>.generate(
            SortByEnum.values.length,
            (index) => GestureDetector(
              onTap: () {
                selectedSortBy.value = SortByEnum.values[index];
              },
              child: ValueListenableBuilder<SortByEnum?>(
                  valueListenable: selectedSortBy,
                  builder: (context, value, _) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 5),
                      decoration: BoxDecoration(
                          color: (value?.name == SortByEnum.values[index].name)
                              ? themeData.primaryColor
                              : null,
                          border: Border.all(
                              color:
                                  (value?.name == SortByEnum.values[index].name)
                                      ? themeData.primaryColor
                                      : themeData.disabledColor),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(8))),
                      child: TextWidget(
                          textContent: SortByEnum.values[index].name,
                          tStyle: themeData
                              .extension<TextStyleThemeExtension>()!
                              .regular12!),
                    );
                  }),
            ),
          ),
        )
      ],
    );
  }
}
