import 'package:daiv/common_import.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FilterWidget extends StatefulWidget {
  const FilterWidget({super.key});

  @override
  State<FilterWidget> createState() => _FilterWidgetState();
}

class _FilterWidgetState extends State<FilterWidget> {
  RangeValues _priceRange = const RangeValues(0, 10000);

  List<String> categories = [
    "Price",
    "Prasadam",
    "Daan",
    "Seva",
    "Dosha",
    "States",
    "Purpose",
    "Deity",
    "Discounts",
    "Ratings"
  ];
  int selectedCategoryIndex = 0;

  Map<String, List<Map<String, String>>> categoryOptions = {
    "Prasadam": [
      {"name": "Ladoo", "imageUrl": "assets/ladoo.png"},
      {"name": "Chakli", "imageUrl": "assets/chakli.png"},
      {"name": "Tamarind Rice", "imageUrl": "assets/tamarind_rice.png"},
      {"name": "Pongal", "imageUrl": "assets/pongal.png"},
      {"name": "Boondi", "imageUrl": "assets/boondi.png"},
    ],
    "Daan": [
      {"name": "Education", "imageUrl": "assets/education.png"},
      {"name": "Food Donation", "imageUrl": "assets/food_donation.png"},
      {
        "name": "Temple Construction",
        "imageUrl": "assets/temple_construction.png"
      },
    ],
    "Seva": [
      {"name": "Volunteer", "imageUrl": "assets/volunteer.png"},
      {"name": "Cleaning", "imageUrl": "assets/cleaning.png"},
      {"name": "Cooking", "imageUrl": "assets/cooking.png"},
    ],
    "Dosha": [
      {"name": "Naga Dosha", "imageUrl": "assets/naga_dosha.png"},
      {"name": "Rahu Dosha", "imageUrl": "assets/rahu_dosha.png"},
      {"name": "Ketu Dosha", "imageUrl": "assets/ketu_dosha.png"},
    ],
    "States": [
      {"name": "Tamil Nadu", "imageUrl": "assets/tamil_nadu.png"},
      {"name": "Karnataka", "imageUrl": "assets/karnataka.png"},
      {"name": "Kerala", "imageUrl": "assets/kerala.png"},
      {"name": "Andhra Pradesh", "imageUrl": "assets/andhra_pradesh.png"},
    ],
    "Purpose": [
      {"name": "Marriage", "imageUrl": "assets/marriage.png"},
      {"name": "Health", "imageUrl": "assets/health.png"},
      {"name": "Wealth", "imageUrl": "assets/wealth.png"},
      {"name": "Education", "imageUrl": "assets/education.png"},
    ],
    "Deity": [
      {"name": "Shiva", "imageUrl": "assets/shiva.png"},
      {"name": "Vishnu", "imageUrl": "assets/vishnu.png"},
      {"name": "Ganesha", "imageUrl": "assets/ganesha.png"},
      {"name": "Lakshmi", "imageUrl": "assets/lakshmi.png"},
    ],
    "Discounts": [
      {"name": "10% off", "imageUrl": "assets/10_percent_off.png"},
      {"name": "20% off", "imageUrl": "assets/20_percent_off.png"},
      {"name": "30% off", "imageUrl": "assets/30_percent_off.png"},
    ],
    "Ratings": [
      {"name": "1 Star", "imageUrl": "assets/1_star.png"},
      {"name": "2 Stars", "imageUrl": "assets/2_stars.png"},
      {"name": "3 Stars", "imageUrl": "assets/3_stars.png"},
      {"name": "4 Stars", "imageUrl": "assets/4_stars.png"},
      {"name": "5 Stars", "imageUrl": "assets/5_stars.png"},
    ],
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
        appBar: AppBar(
          title: const Text('Filter'),
        ),
        body: Row(
          children: [
            Container(
              width: 120,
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
                            ? FontWeight.bold
                            : FontWeight.normal,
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
                      padding: const EdgeInsets.all(16.0),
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

                              thumbShape:
                                  const _CustomThumbShape(), // Custom thumb shape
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
                          categories[selectedCategoryIndex] == "Ratings"
                              ? SizedBox()
                              : Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: TextField(
                                    controller: searchController,
                                    decoration: InputDecoration(
                                      hintText: 'Search',
                                      border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      prefixIcon: const Icon(Icons.search),
                                    ),
                                    onChanged: (value) {
                                      setState(() {});
                                    },
                                  ),
                                ),
                          Expanded(
                            child: ListView.builder(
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
                                            "States" ||
                                        categories[selectedCategoryIndex] ==
                                            "Deity" ||
                                        categories[selectedCategoryIndex] ==
                                            "Ratings";
                                bool isRating =
                                    categories[selectedCategoryIndex] ==
                                        "Ratings";

                                return InkWell(
                                  onTap: () {
                                    setState(() {
                                      if (isMultiSelectionCategory) {
                                        categorySelection[categories[
                                                selectedCategoryIndex]]![
                                            optionIndex] = !categorySelection[
                                                categories[
                                                    selectedCategoryIndex]]![
                                            optionIndex];
                                      } else {
                                        for (int i = 0;
                                            i <
                                                categorySelection[categories[
                                                        selectedCategoryIndex]]!
                                                    .length;
                                            i++) {
                                          categorySelection[categories[
                                                  selectedCategoryIndex]]![i] =
                                              (i == optionIndex);
                                        }
                                      }
                                    });
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(
                                        vertical: 4.0, horizontal: 8.0),
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      children: [
                                        if (!isRating)
                                          Image.asset(
                                            AssetsPath.homeCate,
                                            width: 40,
                                            height: 40,
                                            fit: BoxFit.fill,
                                          ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: categories[
                                                      selectedCategoryIndex] ==
                                                  "Ratings"
                                              ? Row(
                                                  children: [
                                                    Text("${index + 1}",
                                                        style: const TextStyle(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          color: Colors.black,
                                                        )),
                                                    5.wGap,
                                                    CustomSvgIcons(
                                                      icon: SvgIcons.starIcon,
                                                      height: 12,
                                                    ),
                                                    5.wGap,
                                                    const Text("& abouve",
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          color: Colors.black,
                                                        )),
                                                  ],
                                                )
                                              : Text(option['name']!,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black,
                                                  )),
                                        ),
                                        if (isMultiSelectionCategory)
                                          Checkbox(
                                            activeColor:
                                                const Color(0xffcd9738),
                                            checkColor: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      5), // Adjust the curvature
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
                                          )
                                        else
                                          Container(
                                            height: 20,
                                            width: 20,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color:
                                                      const Color(0xffcd9738)),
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
