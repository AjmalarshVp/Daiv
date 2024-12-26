import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/bloc/sort_and_filter/sort_and_filter_bloc.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/widgets/discount_widget.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/widgets/price_range_widget.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/widgets/sort_by_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'arguments/sort_filter_screen_args.dart';

class SortFilterScreen extends StatefulWidget {
  const SortFilterScreen({required this.args, super.key});

  final SortFilterScreenArgs args;

  @override
  State<SortFilterScreen> createState() => _SortFilterScreenState();
}

class _SortFilterScreenState extends State<SortFilterScreen> {
  final ValueNotifier<int> selectedIndex = ValueNotifier(0);
  final ValueNotifier<SortByEnum?> selectedSortBy = ValueNotifier(null);
  final ValueNotifier<double> selectedMin = ValueNotifier(500);
  final ValueNotifier<double> selectedMax = ValueNotifier(12000);
  final ValueNotifier<int> selectedDiscount = ValueNotifier(0);
  final ValueNotifier<String?> selectedColor = ValueNotifier(null);

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final keys = [
      "Price",
      "Discounts",
    ];

    return CustomScaffold(
      appBar: CustomAppBar(
        title: "Filter",
      ),
      body: BlocProvider.value(
        value: BlocProvider.of<SortAndFilterBloc>(widget.args.context)
          ..add(GetFilters()),
        child: SafeArea(
          child: Container(
            color: themeData.cardColor,
            child: Row(
              children: [
                SizedBox(
                  width: 108.w,
                  child: Padding(
                    padding: EdgeInsets.only(top: 24.h),
                    child: Column(
                      children: List<Widget>.generate(
                        keys.length,
                        (index) => GestureDetector(
                          onTap: () {
                            selectedIndex.value = index;
                          },
                          child: ValueListenableBuilder<int>(
                              valueListenable: selectedIndex,
                              builder: (context, value, _) {
                                return Container(
                                  width: 108.w,
                                  height: 52.h,
                                  padding: EdgeInsets.only(left: 16.w),
                                  alignment: Alignment.centerLeft,
                                  decoration: BoxDecoration(
                                    color: (value == index)
                                        ? themeData.primaryColor
                                        : themeData.dividerTheme.color,
                                    border: Border(
                                      top: BorderSide(
                                        color:
                                            themeData.cardColor, // Border color
                                        width: 3.0, // Border width
                                      ),
                                    ),
                                  ),
                                  child: TextWidget(
                                      textContent: keys[index],
                                      tStyle: themeData
                                          .extension<TextStyleThemeExtension>()!
                                          .regular14!),
                                );
                              }),
                        ),
                      ),
                    ),
                  ),
                ),
                VerticalDivider(
                  color: themeData.dividerTheme.color,
                  width: 1.w,
                ),
                BlocBuilder<SortAndFilterBloc, SortAndFilterState>(
                    builder: (context, state) {
                  if (state is Filters) {
                    selectedSortBy.value = state.selectedSortBy;
                    selectedMin.value = state.selectedMin;
                    selectedMax.value = state.selectedMax;
                    selectedDiscount.value = state.selectedDiscount;
                  }

                  return Container(
                    width: 265.w,
                    padding: EdgeInsets.only(top: 24.h, left: 10.w),
                    child: ValueListenableBuilder<int>(
                        valueListenable: selectedIndex,
                        builder: (context, value, _) {
                          return [
                            SortByWidget(selectedSortBy: selectedSortBy),
                            PriceRangeWidget(
                              selectedMax: selectedMax,
                              selectedMin: selectedMin,
                            ),
                            DiscountWidget(selectedDiscount: selectedDiscount)
                          ][selectedIndex.value];
                        }),
                  );
                })
              ],
            ),
          ),
        ),
      ),
      bottomSheet: Container(
        height: 84.h,
        color: themeData.extension<CustomColors>()!.blackColor.secondColor,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CommonElevatedButton(
              label: "Clear All",
              isBorderEnable: true,
              width: 163,
              onPressed: () {
                BlocProvider.of<SortAndFilterBloc>(widget.args.context)
                    .add(ClearFilters());
              },
            ),
            16.wGap,
            CommonElevatedButton(
                label: "Apply",
                width: 163,
                onPressed: () {
                  BlocProvider.of<SortAndFilterBloc>(widget.args.context)
                      .add(ApplyFilters(
                    selectedSortBy: selectedSortBy.value,
                    selectedMin: selectedMin.value,
                    selectedMax: selectedMax.value,
                    selectedDiscount: selectedDiscount.value,
                  ));

                  context.pop();
                })
          ],
        ),
      ),
    );
  }
}
