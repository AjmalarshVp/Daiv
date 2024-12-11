import 'package:daiv/common_import.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';

class FilterWidget extends StatefulWidget {
  @override
  _FilterWidgetState createState() => _FilterWidgetState();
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

    // Collect selected price range
    selectedFilters["Price"] = {
      "min": _priceRange.start.toInt(),
      "max": _priceRange.end.toInt(),
    };

    categoryOptions.forEach((category, options) {
      List<String> selectedOptions = [];
      for (int i = 0; i < options.length; i++) {
        if (categorySelection[category]![i]) {
          selectedOptions.add(options[i]['name']!); // Access the name field
        }
      }
      selectedFilters[category] = selectedOptions;
    });

    print("Selected Filters: $selectedFilters");
  }

  @override
  Widget build(BuildContext context) {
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

            // Right-side filter options
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (categories[selectedCategoryIndex] == "Price")
                    // Price filter
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Select price range"),
                          RangeSlider(
                            values: _priceRange,
                            activeColor: const Color(0xffcd9738),
                            min: 0,
                            max: 10000,
                            divisions: 20,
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
                        ],
                      ),
                    ),

                  if (categories[selectedCategoryIndex] != "Price")
                    // Dynamic filter options for selected category
                    Expanded(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextField(
                              controller: searchController,
                              decoration: InputDecoration(
                                hintText: 'Search',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.0),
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
                                        .contains(
                                            searchController.text.toLowerCase()))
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
                                        Image.asset(
                                          AssetsPath.homeCate,
                                          width: 40,
                                          height: 40,
                                          fit: BoxFit.fill,
                                        ),
                                        const SizedBox(width: 8),
                                        // Display the option name
                                        Expanded(
                                          child: Text(option['name']!,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black,
                                              )),
                                        ),
                                        if (isMultiSelectionCategory)
                                          Checkbox(
                                            activeColor: Color(0xffcd9738),
                                            checkColor: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(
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
                                                  color: const Color(0xffcd9738)),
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
                  label: "Clear All",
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
                label: "Apply",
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
