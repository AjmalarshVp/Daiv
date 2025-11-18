import 'package:daiv/common_import.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PujariFilterWidget extends StatefulWidget {
  final Function(Map<String, dynamic>)? onApply;
  const PujariFilterWidget({super.key,required this.onApply});

  @override
  State<PujariFilterWidget> createState() => _PujariFilterWidgetState();
}

class _PujariFilterWidgetState extends State<PujariFilterWidget> {
  RangeValues _priceRange = const RangeValues(0, 10000);

  List<String> categories = [
    "Price",
    "Experience",
    "Category",
    "Rituals",
    "Languages",
    "Religious Spec",
    "State",
    "Puja Mode",
    "Discounts",
    "Ratings"
  ];
  int selectedCategoryIndex = 0;

  Map<String, List<Map<String, String>>> categoryOptions = {
    "Experience": [
      {
        "name": "Above 10 years",
      },
      {
        "name": "7-10 years",
      },
      {
        "name": "5-7 years",
      },
      {
        "name": "3-5 years",
      },
      {
        "name": "1 years",
      },
    ],
    "Category": [
      {"name": "Sandhya Vandanam"},
      {"name": "Festival Related Puja"},
      {"name": "Life Event - Birth/Naming Ceremonies"},
      {"name": "Life Event - Marriage Ceremonies"},
      {"name": "Life Event - Death Rituals"},
      {"name": "Special Pujas - Health Related"},
      {"name": "Special Pujas - Wealth Related"},
      {"name": "Special Pujas - Corporate Events"},
      {"name": "Special Pujas - Corporate Events"},
    ],
    "Rituals": [
      {"name": "Sandhya Vandanam"},
      {"name": "Ganesh Puja"},
      {"name": "Navagraha Puja"},
      {"name": "Diwali Puja"},
      {"name": "Holi Puja"},
      {"name": "Dussehra Puja"},
      {"name": "Namakaran"},
      {"name": "Annaprashan"},
      {"name": "Vivah Puja"},
      {"name": "Saptapadi"},
      {"name": "Shraddha"},
      {"name": "Tarpan"},
      {"name": "Navagraha  Shanti"},
      {"name": "Dhanvantri Puja"},
    ],
    "State": [
      {
        "name": "Jammu and Kashmir",
        "imageUrl": AssetsPath.jammu,
      },
      {
        "name": "Rajasthan",
        "imageUrl": AssetsPath.rajastan,
      },
      {
        "name": "Himachal Pradesh",
        "imageUrl": AssetsPath.himachal,
      },
      {
        "name": "Punjab",
        "imageUrl": AssetsPath.jammu,
      },
      {
        "name": "Haryana",
        "imageUrl": AssetsPath.jammu,
      },
      {
        "name": "Uttarakhand",
        "imageUrl": AssetsPath.jammu,
      },
    ],
    "Languages": [
      {"name": "Marriage", "imageUrl": "assets/marriage.png"},
      {"name": "Health", "imageUrl": "assets/health.png"},
      {"name": "Wealth", "imageUrl": "assets/wealth.png"},
      {"name": "Education", "imageUrl": "assets/education.png"},
    ],
    "Religious Spec": [
      {"name": "Rigveda"},
      {"name": "Samaveda"},
      {"name": "Yajurveda"},
      {"name": "Atharvaveda"},
    ],
    "Puja Mode": [
      {
        "name": "Offline",
      },
      {"name": "Online"},
    ],
    "Ratings": [
      {
        "name": " ",
      },
      {
        "name": " ",
      },
      {
        "name": " ",
      },
      {
        "name": " ",
      },
      {
        "name": " ",
      },
    ],
    "Discounts": [
      {"name": "50% & above"},
      {"name": "40% & above"},
      {"name": "30% & above"},
      {"name": "20% & above"},
      {"name": "10% & above"},
    ]
  };

  Map<String, List<bool>> categorySelection = {};

  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    categoryOptions.forEach((key, value) {
      categorySelection[key] = List.generate(value.length, (index) => false);
    });
  }

  void applyFilters() {
    Map<String, dynamic> selectedFilters = {};
    selectedFilters["Price"] = {
      "min": _priceRange.start.toInt(),
      "max": _priceRange.end.toInt(),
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

    print("Selected Filters: $selectedFilters");
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(
          title: 'Filter',
        ),
        body: Row(
          children: [
            Container(
              width: 140,
              decoration: BoxDecoration(
                  border: Border(
                right: BorderSide(color: Colors.grey.shade200, width: 1),
                bottom: BorderSide(color: Colors.grey.shade200, width: 1),
              )),
              child: ListView.builder(
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    selectedTileColor: const Color(0xffcd9738),
                    title: Text(
                      categories[index],
                      style: TextStyle(
                        color: selectedCategoryIndex == index
                            ? Colors.white
                            : Colors.black,
                        fontWeight: selectedCategoryIndex == index
                            ? FontWeight.w500
                            : FontWeight.w500,
                        fontSize: 13,
                        fontFamily: "Manrope"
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (categories[selectedCategoryIndex] == "Price")
                    Padding(
                      padding: const EdgeInsets.all(13.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          20.hGap,
                          Text(appLocalization.selectPriceRange),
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
                              max: 10000,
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

                  if (categories[selectedCategoryIndex] != "Price")
                    Expanded(
                      child: Column(
                        children: [
                          categories[selectedCategoryIndex] == "Category"
                              ? SizedBox()
                              : const Padding(
                                  padding: EdgeInsets.all(0.0),
                                ),
                          Expanded(
                            child: ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: categoryOptions[
                                      categories[selectedCategoryIndex]]!
                                  .where((option) => option['name']!
                                      .toLowerCase()
                                      .contains(
                                          searchController.text.toLowerCase()))
                                  .length,
                              itemBuilder: (context, index) {
                                var filteredOptions = categoryOptions[
                                        categories[selectedCategoryIndex]]!
                                    .where((option) => option['name']!
                                        .toLowerCase()
                                        .contains(searchController.text
                                            .toLowerCase()))
                                    .toList();
                                var option = filteredOptions[index];
                                int optionIndex = categoryOptions[
                                        categories[selectedCategoryIndex]]!
                                    .indexOf(option);

                                bool isMultiSelectionCategory =
                                    categories[selectedCategoryIndex] ==
                                            "Experience" ||
                                        categories[selectedCategoryIndex] ==
                                            "Category" ||
                                        categories[selectedCategoryIndex] ==
                                            "Rituals" ||
                                        categories[selectedCategoryIndex] ==
                                            "Puja Mode" ||
                                        categories[selectedCategoryIndex] ==
                                            "Religious Spec" ||
                                        categories[selectedCategoryIndex] ==
                                            "Discounts";

                                bool isLanguagesCategory =
                                    categories[selectedCategoryIndex] ==
                                        "Languages";
                                bool isRating =
                                    categories[selectedCategoryIndex] ==
                                        "Ratings";
                                return InkWell(
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(
                                        vertical: 0.0, horizontal: 0.0),
                                    padding: const EdgeInsets.all(0.0),
                                    child: Row(
                                      children: [
                                        // If multi-selection is enabled, display a checkbox
                                        if (isMultiSelectionCategory)
                                          Checkbox(
                                            activeColor:
                                                const Color(0xffcd9738),
                                            checkColor: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                            value: categorySelection[categories[
                                                    selectedCategoryIndex]]![
                                                optionIndex],
                                            onChanged: (bool? value) {
                                              setState(() {
                                                categorySelection[categories[
                                                        selectedCategoryIndex]]![
                                                    optionIndex] = value!;
                                              });
                                            },
                                          ),

                                        if (categories[selectedCategoryIndex] ==
                                            'State')
                                          Row(
                                            children: [
                                              Checkbox(
                                                activeColor:
                                                    const Color(0xffcd9738),
                                                checkColor: Colors.white,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                ),
                                                value: categorySelection[categories[
                                                        selectedCategoryIndex]]![
                                                    optionIndex],
                                                onChanged: (bool? value) {
                                                  setState(() {
                                                    categorySelection[categories[
                                                            selectedCategoryIndex]]![
                                                        optionIndex] = value!;
                                                  });
                                                },
                                              ),
                                              const SizedBox(width: 10),
                                              // Image.asset(
                                              //   option['imageUrl'] ?? '',
                                              //   height: 30,
                                              //   width: 30,
                                              // ),
                                            ],
                                          ),

                                        // If the category is "Rating", display the rating checkboxes
                                        if (isRating)
                                          Row(
                                            children: [
                                              Checkbox(
                                                activeColor:
                                                    const Color(0xffcd9738),
                                                checkColor: Colors.white,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                ),
                                                value: categorySelection[categories[
                                                        selectedCategoryIndex]]![
                                                    optionIndex],
                                                onChanged: (bool? value) {
                                                  setState(() {
                                                    categorySelection[categories[
                                                            selectedCategoryIndex]]![
                                                        optionIndex] = value!;
                                                  });
                                                },
                                              ),
                                              Text("${index + 1}",
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 15,
                                                    color: Colors.black,
                                                  )),
                                              CustomSvgIcons(
                                                icon: SvgIcons.starIcon,
                                                height: 12,
                                              ),
                                              5.wGap,
                                              const Text(
                                                "& above",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black,
                                                  fontSize: 15
                                                ),
                                              ),
                                            ],
                                          ),

                                        // If it's a Languages Category, handle the tap event and toggle selection
                                        if (isLanguagesCategory)
                                          InkWell(
                                            onTap: () {
                                              setState(() {
                                                categorySelection[categories[
                                                        selectedCategoryIndex]]![
                                                    optionIndex] = !(categorySelection[
                                                        categories[
                                                            selectedCategoryIndex]]![
                                                    optionIndex]);
                                              });
                                            },
                                            child: Container(
                                              height: 20,
                                              width: 20,
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color:
                                                      const Color(0xffcd9738),
                                                ),
                                                shape: BoxShape.circle,
                                              ),
                                              child: (categorySelection[categories[
                                                          selectedCategoryIndex]]![
                                                      optionIndex])
                                                  ? const Icon(
                                                      Icons.circle,
                                                      color: Color(0xffcd9738),
                                                      size: 15,
                                                    )
                                                  : const SizedBox(),
                                            ),
                                          ),

                                        // Display the option name text for all categories
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            option['name']!,
                                            style: const TextStyle(
                                              fontSize: 13,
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
                  // Bottom buttons
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: CommonElevatedButton(
                  label: appLocalization.clearAll,
                  textColor: Colors.black,
                  onPressed: () {
                    setState(() {
                      _priceRange = const RangeValues(0, 10000);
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
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                  child: CommonElevatedButton(
                label: appLocalization.apply,
                onPressed: applyFilters,
                shadow: true,
              )),
            ],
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

    // Draw the thumb with a border
    context.canvas.drawCircle(center, 12.0, fillPaint); // Filled circle
    context.canvas.drawCircle(center, 12.0, borderPaint); // Border circle
  }
}
