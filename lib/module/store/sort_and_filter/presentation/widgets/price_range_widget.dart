import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_xlider/flutter_xlider.dart';

class PriceRangeWidget extends StatelessWidget {
  const PriceRangeWidget(
      {super.key, required this.selectedMax, required this.selectedMin});
  final double min = 500;
  final double max = 12000;
  final ValueNotifier<double> selectedMax;
  final ValueNotifier<double> selectedMin;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final appLocalizations = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 15.0),
          child: TextWidget(
              textContent: "Price",
              tStyle:
                  themeData.extension<TextStyleThemeExtension>()!.medium16!),
        ),
        FlutterSlider(
          values: [min, max],
          rangeSlider: true,
          max: max,
          min: min,
          tooltip: FlutterSliderTooltip(custom: (_) {
            return const SizedBox(
              width: 1,
              height: 1,
            );
          }),
          trackBar: FlutterSliderTrackBar(
            inactiveTrackBar: BoxDecoration(
              color: themeData.extension<CustomColors>()!.grayColors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            activeTrackBar: BoxDecoration(
              color:
                  themeData.extension<CustomColors>()!.greenColors.secondColor,
              borderRadius: BorderRadius.circular(8),
            ),
            activeTrackBarHeight: 5.h,
            inactiveTrackBarHeight: 5.h,
          ),
          handler: FlutterSliderHandler(
            decoration: const BoxDecoration(
              color: Colors.transparent,
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: CustomSvgIcons(
                icon: SvgIcons.starIcon,
              ),
            ),
          ),
          rightHandler: FlutterSliderHandler(
            decoration: const BoxDecoration(
              color: Colors.transparent,
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: CustomSvgIcons(
                icon: SvgIcons.starIcon,
              ),
            ),
          ),
          onDragging: (handlerIndex, lowerValue, upperValue) {
            selectedMin.value = lowerValue;
            selectedMax.value = upperValue;
          },
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidget(
                  textContent: '₹${min.toInt()}(Min)',
                  tStyle: themeData
                      .extension<TextStyleThemeExtension>()!
                      .regular13CadetBlue!),
              TextWidget(
                  textContent: '₹${max.toInt()}(Max)',
                  tStyle: themeData
                      .extension<TextStyleThemeExtension>()!
                      .regular13CadetBlue!),
            ],
          ),
        ),
      ],
    );
  }
}
