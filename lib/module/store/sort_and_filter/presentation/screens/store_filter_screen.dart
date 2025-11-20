import 'dart:developer' as dev;
import 'package:daiv/common_import.dart';
import 'package:daiv/module/store/products/presentation/bloc/products/products_bloc.dart';
import 'package:daiv/module/store/sort_and_filter/domain/repositories/sort_and_filter_api_impl.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/bloc/sort_and_filter/sort_and_filter_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../data/model/filter_categories_model.dart';

class StoreFilterScreen extends StatefulWidget {
  final ProductsBloc bloc;
  final bool isProduct;
  final categoryId;
  final bool isCategory;
  final int? subcategoryId;
  final Map<String, dynamic>? filtersValues;

  const StoreFilterScreen({
    super.key,
    required this.bloc,
    required this.categoryId,
    required this.isProduct,
    required this.isCategory,
    this.subcategoryId,
    this.filtersValues,
  });

  @override
  State<StoreFilterScreen> createState() => _StoreFilterScreenState();
}

class _StoreFilterScreenState extends State<StoreFilterScreen> {
  RangeValues _priceRange = const RangeValues(0, 5000);

  List<String> categories = ["Price", "Category", "Discounts"];
  int selectedCategoryIndex = 0;

  // Store dynamic categories from API
  List<Categories> apiCategories = [];

   Map<String, List<Map<String, String>>> categoryOptions = {
  //   /*"Category": [
  //     {"name": "Daily Puja Kit"},
  //     {"name": "Idols Combo Kit"},
  //     {"name": "Festival Kits"},
  //     {"name": "Puja Utensils"},
  //     {"name": "Flowers Kit"},
  //   ],*/
    "Discounts": [
      {"name": "50% & above "},
      {"name": "40% & above "},
      {"name": "30% & above "},
      {"name": "20% & above "},
      {"name": "10% & above "},
    ],
   };
 List<String> selectedSubCategories = [];

  Map<String, List<bool>> categorySelection = {};
  Map<String, dynamic> selectedFilters = {};
  TextEditingController searchController = TextEditingController();
  final SortAndFilterBloc sortAndFilterBloc = SortAndFilterBloc(sortAndFilterApi: SortAndFilterApiImpl());


  @override
  void initState() {
    super.initState();
    assignFilters();
    sortAndFilterBloc.add(GetFilterCategories());
    // dev.log("_priceRange end :"+_priceRange.end.toString());
    // categoryOptions.forEach((key, value) {
    //   categorySelection[key] = List.generate(value.length, (index) => false);
    // });
  }

  assignFilters() {
    if (widget.filtersValues != null) {
      if (widget.filtersValues?["Price"]?["highRange"] != null &&
          widget.filtersValues?["Price"]?["lowRange"] != null) {
        _priceRange = RangeValues(
            double.parse(
                (widget.filtersValues?["Price"]?["lowRange"] ?? "").toString()),
            double.parse((widget.filtersValues?["Price"]?["highRange"] ?? "")
                .toString()));
      }
      if (widget.filtersValues?["SubCategories"] != null) {
            selectedSubCategories = widget.filtersValues!["SubCategories"];
      }
      // Initialize selection map
      categoryOptions.forEach((key, value) {
        categorySelection[key] = List.generate(value.length, (index) => false);

        //  Check for Category or Discounts matches
        if (widget.filtersValues?[key] != null &&
            widget.filtersValues?[key] is List &&
            widget.filtersValues![key].isNotEmpty) {

          // Convert selected filters list to List<String>
          List<String> selectedValues =
          List<String>.from(widget.filtersValues![key]);

          // Compare with available options
          for (int i = 0; i < value.length; i++) {
            String optionName = value[i]['name'] ?? '';
            if (selectedValues.contains(optionName)) {
              categorySelection[key]![i] = true;
            }
          }
        }
      });
    }

    print("widget.filtersValues?=="+(widget.filtersValues?["Category"]).toString());
  }

  void applyFilters(BuildContext context) {
    Map<String, dynamic> selectedFilters = {};
    selectedFilters["Price"] = {
      "lowRange": _priceRange.start.toInt(),
      "highRange": _priceRange.end.toInt(),
    };

    categoryOptions.forEach((category, options) {
      List<String> selectedOptions = [];
      for (int i = 0; i < options.length; i++) {
        if (categorySelection[category]![i]) {
          selectedOptions.add(options[i]['name']!);
        }
      }
      selectedFilters[category] = selectedOptions;
    });
    // Collect selected subcategories
    selectedFilters["SubCategories"] = selectedSubCategories;
    if (widget.isCategory) {
      final queryParameters = {
        "productType": widget.isProduct ? "PRODUCT" : "PUJA_KIT",
        "lowRange": selectedFilters["Price"]["lowRange"].toString(),
        "highRange": selectedFilters["Price"]["highRange"].toString(),
        "discounts": selectedFilters["Discounts"]
            .map((d) => d.replaceAll(RegExp(r'[^0-9]'), '')) // extract numbers
            .join(","),
        if (selectedSubCategories.isNotEmpty)
          "subCategoryIds":
          selectedSubCategories.map((id) => id.toString()).toList(),
      };

      print(".........widget.categoryId..${widget.categoryId}");
      widget.bloc.add(GetProductsByCategory(
          categoryId: widget.categoryId ?? 0,
          isProduct: widget.isProduct ? true : false,
          queryParameters: queryParameters));
    } else {
      final queryParameters = {
        "productType": widget.isProduct ? "PRODUCT" : "PUJA_KIT",
        "subCategoryIds": widget.subcategoryId,
        "lowRange": selectedFilters["Price"]["lowRange"].toString(),
        "highRange": selectedFilters["Price"]["highRange"].toString(),
        "discounts": selectedFilters["Discounts"]
            .map((d) => d.replaceAll(RegExp(r'[^0-9]'), '')) // extract numbers
            .join(","),
        if (selectedSubCategories.isNotEmpty)
          "subCategoryIds":
          selectedSubCategories.map((id) => id.toString()).toList(),
      };
      widget.bloc.add(GetProductsBySubCategory(
          subCategoryId: widget.subcategoryId ?? 0,
          categoryId: widget.categoryId,
          queryParameters: queryParameters));
    }
    dev.log("_priceRange start :" + _priceRange.start.toString());
    dev.log("_priceRange end :" + _priceRange.end.toString());
    context.pop({"filters": selectedFilters});
  }

  void _updateCategoryOptions(List<Categories> categories) {
      apiCategories = categories;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 26.h),
      child: SafeArea(
        child: CustomScaffold(
          backgroundColor: Colors.white,
          appBar: CustomAppBar(
            title: 'Filter',
          ),
          body: SafeArea(
            child: Row(
              children: [
                Container(
                  width: 125,
                  decoration: BoxDecoration(
                      border: Border(
                    right: BorderSide(color: Colors.grey.shade200, width: 1),
                    bottom: BorderSide(color: Colors.grey.shade200, width: 1),
                  )),
                  child: Material(
                    color: Colors.transparent,
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          selectedTileColor: const Color(0xffcd9738),
                          tileColor: Colors.transparent,
                          title: Center(
                            child: Text(
                              categories[index],
                              style: TextStyle(
                                color: selectedCategoryIndex == index
                                    ? Colors.white
                                    : Colors.black,
                                fontWeight: selectedCategoryIndex == index
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                          selected: selectedCategoryIndex == index,
                          onTap: () {
                            setState(() {
                              selectedCategoryIndex = index;
                            });
                          },
                        );
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (categories[selectedCategoryIndex] == "Price")
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              20.hGap,
                              const Text("Select price range"),
                              5.hGap,
                              SliderTheme(
                                data: SliderTheme.of(context).copyWith(
                                  activeTrackColor: const Color(0xffcd9738),
                                  inactiveTrackColor: Colors.grey.shade300,
                                  thumbColor: Colors.white,
                                  overlayColor: const Color(0x29cd9738),
                                  valueIndicatorColor: const Color(0xffcd9738),
                                  activeTickMarkColor: Colors.transparent,
                                  inactiveTickMarkColor: Colors.transparent,
                                  trackHeight: 6.0,
                                  thumbShape: const _CustomThumbShape(),
                                ),
                                child: RangeSlider(
                                  values: _priceRange,
                                  min: 0,
                                  max: 5000,
                                  divisions: 30,
                                  labels: RangeLabels(
                                    "₹${_priceRange.start.toInt()}",
                                    "₹${_priceRange.end.toInt()}",
                                  ),
                                  onChanged: (RangeValues values) {
                                    setState(() {
                                      _priceRange = values;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                      // if (categories[selectedCategoryIndex] != "Price")
                      //   Expanded(
                      //     child: Column(
                      //       children: [
                      //         categories[selectedCategoryIndex] == "Category"
                      //             ? SizedBox()
                      //             : const Padding(
                      //                 padding: EdgeInsets.all(8.0),
                      //               ),
                      //         Expanded(
                      //           child: ListView.builder(
                      //             itemCount: categoryOptions[
                      //                     categories[selectedCategoryIndex]]!
                      //                 .where((option) => option['name']!
                      //                     .toLowerCase()
                      //                     .contains(searchController.text
                      //                         .toLowerCase()))
                      //                 .length,
                      //             itemBuilder: (context, index) {
                      //               var filteredOptions = categoryOptions[
                      //                       categories[selectedCategoryIndex]]!
                      //                   .where((option) => option['name']!
                      //                       .toLowerCase()
                      //                       .contains(searchController.text
                      //                           .toLowerCase()))
                      //                   .toList();
                      //               var option = filteredOptions[index];
                      //               int optionIndex = categoryOptions[
                      //                       categories[selectedCategoryIndex]]!
                      //                   .indexOf(option);
                      //
                      //               bool isMultiSelectionCategory =
                      //                   categories[selectedCategoryIndex] ==
                      //                           "Category" ||
                      //                       categories[selectedCategoryIndex] ==
                      //                           "Discounts";
                      //               return InkWell(
                      //                 child: Container(
                      //                   margin: const EdgeInsets.symmetric(
                      //                       vertical: 4.0, horizontal: 8.0),
                      //                   padding: const EdgeInsets.all(8.0),
                      //                   child: Row(
                      //                     children: [
                      //                       if (isMultiSelectionCategory)
                      //                         Checkbox(
                      //                           activeColor:
                      //                               const Color(0xffcd9738),
                      //                           checkColor: Colors.white,
                      //                           shape: RoundedRectangleBorder(
                      //                             borderRadius:
                      //                                 BorderRadius.circular(5),
                      //                           ),
                      //                           value: categorySelection[categories[
                      //                                   selectedCategoryIndex]]![
                      //                               optionIndex],
                      //                           onChanged: (bool? value) {
                      //                             setState(() {
                      //                               categorySelection[categories[
                      //                                       selectedCategoryIndex]]![
                      //                                   optionIndex] = value!;
                      //                             });
                      //                           },
                      //                         ),
                      //                       const SizedBox(width: 5),
                      //                       Expanded(
                      //                         child: Text(
                      //                           option['name']!,
                      //                           style: const TextStyle(
                      //                             fontSize: 18,
                      //                             // Increased font size for better visibility
                      //                             fontWeight: FontWeight.w500,
                      //                             // Slightly bolder text for emphasis
                      //                             color: Colors
                      //                                 .black, // Text color
                      //                           ),
                      //                         ),
                      //                       ),
                      //                     ],
                      //                   ),
                      //                 ),
                      //               );
                      //             },
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // Bottom buttons

                      // Category and Discounts List
                      if (categories[selectedCategoryIndex] != "Price")
                        Expanded(
                          child: categories[selectedCategoryIndex] == "Category"
                              ? BlocBuilder<SortAndFilterBloc, SortAndFilterState>(
                            bloc: sortAndFilterBloc,
                            builder: (context, state) {
                              if(state is FilterSubCategories){
                                _updateCategoryOptions(state.categories);
                              }
                              if (apiCategories.isEmpty) {
                                return const Center(
                                  child: CircularProgressIndicator(
                                    color: Color(0xffcd9738),
                                  ),
                                );
                              }

                              return ListView.builder(
                                padding: const EdgeInsets.symmetric(vertical: 8.0),
                                itemCount: apiCategories.length,
                                itemBuilder: (context, categoryIndex) {
                                  var category = apiCategories[categoryIndex];
                                  int categoryId = category.categoryId!;

                                  return ExpansionTile(
                                    tilePadding: const EdgeInsets.symmetric(
                                        horizontal: 16.0, vertical: 4.0),
                                    title: Text(
                                      category.categoryName ?? '',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                    ),
                                    iconColor: const Color(0xffcd9738),
                                    collapsedIconColor: Colors.black54,
                                    children: [
                                      Container(
                                        margin: const EdgeInsets.symmetric(horizontal: 8),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Column(
                                          children: category.subCategories?.map((subCategory) {
                                            int subCategoryId = subCategory.subCategoryId!;
                                            bool isSelected =
                                            selectedSubCategories.contains(subCategoryId.toString());

                                            return InkWell(
                                              onTap: () {
                                                setState(() {
                                                  if (isSelected) {
                                                    selectedSubCategories.remove(subCategoryId.toString());
                                                  } else {
                                                    selectedSubCategories.add(subCategoryId.toString());
                                                  }
                                                });
                                              },
                                              child: Padding(
                                                padding:
                                                const EdgeInsets.symmetric(vertical: 3.0, horizontal: 8.0),
                                                child: Row(
                                                  children: [
                                                    Checkbox(
                                                      activeColor: const Color(0xffcd9738),
                                                      checkColor: Colors.white,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(5),
                                                      ),
                                                      value: isSelected,
                                                      onChanged: (bool? value) {
                                                        setState(() {
                                                          if (value == true) {
                                                            selectedSubCategories.add(subCategoryId.toString());
                                                          } else {
                                                            selectedSubCategories.remove(subCategoryId.toString());
                                                          }
                                                        });
                                                      },
                                                    ),
                                                    const SizedBox(width: 5),
                                                    Expanded(
                                                      child: Text(
                                                        subCategory.subCategoryName ?? '',
                                                        style: const TextStyle(
                                                          fontSize: 15,
                                                          fontWeight: FontWeight.w400,
                                                          color: Colors.black87,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          }).toList() ??
                                              [],
                                        ),
                                      ),
                                    ],

                                    // children: category.subCategories?.map((subCategory) {
                                    //   int subCategoryId = subCategory.subCategoryId!;
                                    //   // bool isSelected = selectedSubCategories[categoryId]
                                    //   //     ?.contains(subCategoryId) ??
                                    //   //     false;
                                    //   bool isSelected =
                                    //       selectedSubCategories.contains(subCategoryId.toString()) ?? false;
                                    //
                                    //   return InkWell(
                                    //     onTap: () {
                                    //       setState(() {
                                    //         if (isSelected) {
                                    //           selectedSubCategories
                                    //               .remove(subCategoryId.toString());
                                    //         } else {
                                    //           selectedSubCategories
                                    //               .add(subCategoryId.toString());
                                    //         }
                                    //       });
                                    //     },
                                    //     child: Container(
                                    //    decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(8)),
                                    //       margin: const EdgeInsets.only(
                                    //           left: 16.0, right: 8.0, top: 0.0, bottom: 0.0),
                                    //       // padding: const EdgeInsets.all(8.0),
                                    //       child: Row(
                                    //         children: [
                                    //           Checkbox(
                                    //             activeColor: const Color(0xffcd9738),
                                    //             checkColor: Colors.white,
                                    //             shape: RoundedRectangleBorder(
                                    //               borderRadius: BorderRadius.circular(5),
                                    //             ),
                                    //             value: isSelected,
                                    //             onChanged: (bool? value) {
                                    //               setState(() {
                                    //                 if (value == true) {
                                    //                   selectedSubCategories
                                    //                       .add(subCategoryId.toString());
                                    //                 } else {
                                    //                   selectedSubCategories
                                    //                       .remove(subCategoryId.toString());
                                    //                 }
                                    //               });
                                    //             },
                                    //           ),
                                    //           const SizedBox(width: 5),
                                    //           Expanded(
                                    //             child: Text(
                                    //               subCategory.subCategoryName ?? '',
                                    //               style: const TextStyle(
                                    //                 fontSize: 15,
                                    //                 fontWeight: FontWeight.w400,
                                    //                 color: Colors.black87,
                                    //               ),
                                    //             ),
                                    //           ),
                                    //         ],
                                    //       ),
                                    //     ),
                                    //   );
                                    // }).toList() ?? [],
                                  );
                                },
                              );
                            },
                          )
                              : ListView.builder(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            itemCount: categoryOptions["Discounts"]!.length,
                            itemBuilder: (context, index) {
                              var option = categoryOptions["Discounts"]![index];

                              return InkWell(
                                onTap: () {
                                  setState(() {
                                    categorySelection["Discounts"]![index] =
                                    !categorySelection["Discounts"]![index];
                                  });
                                },
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                      vertical: 4.0, horizontal: 8.0),
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      Checkbox(
                                        activeColor: const Color(0xffcd9738),
                                        checkColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(5),
                                        ),
                                        value: categorySelection["Discounts"]![index],
                                        onChanged: (bool? value) {
                                          setState(() {
                                            categorySelection["Discounts"]![index] =
                                            value!;
                                          });
                                        },
                                      ),
                                      const SizedBox(width: 5),
                                      Expanded(
                                        child: Text(
                                          option['name']!,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: CommonElevatedButton(
                    label: "Clear All",
                    onPressed: () {
                      setState(() {
                        _priceRange = const RangeValues(0, 5000);
                        categorySelection.forEach((key, value) {
                          for (int i = 0; i < value.length; i++) {
                            value[i] = false;
                          }
                        });
                        searchController.clear();
                      });
                    },
                    shadow: true,
                    bgColor: Colors.white,
                    textColor: Colors.black,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CommonElevatedButton(
                    label: "Apply",
                    onPressed: () => applyFilters(context),
                    shadow: true,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CustomThumbShape extends SliderComponentShape {
  const _CustomThumbShape();

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return const Size(24.0, 24.0); // Custom thumb size
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter? labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final Paint fillPaint = Paint()
      ..color = sliderTheme.thumbColor!
      ..style = PaintingStyle.fill;

    final Paint borderPaint = Paint()
      ..color = Colors.red
      ..strokeWidth = 20.0
      ..style = PaintingStyle.stroke;

    context.canvas.drawCircle(center, 12.0, fillPaint); // Filled circle
    context.canvas.drawCircle(center, 12.0, borderPaint); // Border circle
  }
}
