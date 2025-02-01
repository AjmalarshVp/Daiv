import 'package:daiv/module/seva/data/seva_model.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:daiv/module/seva/presentation/widgets/search_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class StateListScreen extends StatefulWidget {
  const StateListScreen({super.key});

  @override
  StateListScreenState createState() => StateListScreenState();
}

class StateListScreenState extends State<StateListScreen> {
  List<Content> filteredStateList = [
    Content(
      itemId: 0,
      itemName: 'Jammu and Kashmir',
      description: '',
      price: 0,
      thumbnailUrl:
          'https://www.burningcompass.com/countries/india/maps/jammu-and-kashmir-outline-map.jpg',
      itemType: '',
    ),
    Content(
      itemId: 1,
      itemName: 'Himachal Pradesh',
      description: '',
      price: 0,
      thumbnailUrl:
          'https://wheremaps.com/wp-content/uploads/2023/05/himachal-pradesh-outline-map-300x293.jpg',
      itemType: '',
    ),
    Content(
      itemId: 2,
      itemName: 'Sikkim',
      description: '',
      price: 0,
      thumbnailUrl:
          'https://www.burningcompass.com/countries/india/maps/sikkim-outline-map.jpg',
      itemType: '',
    ),
    Content(
      itemId: 3,
      itemName: 'Punjab',
      description: '',
      price: 0,
      thumbnailUrl:
          'https://static.vecteezy.com/system/resources/previews/025/452/318/original/punjab-state-map-administrative-division-of-india-illustration-vector.jpg',
      itemType: '',
    ),
    Content(
      itemId: 4,
      itemName: 'Assam',
      description: '',
      price: 0,
      thumbnailUrl:
          'https://media.istockphoto.com/vectors/assam-map-of-region-india-vector-id1145645981?k=6&m=1145645981&s=170667a&w=0&h=t9Mi0xkvH7Rj8415sMECPbi_6BFvFPP5YWCauYQj6hs=',
      itemType: '',
    ),
    Content(
      itemId: 5,
      itemName: 'Haryana',
      description: '',
      price: 0,
      thumbnailUrl:
          'https://wheremaps.com/wp-content/uploads/2023/05/haryana-outline-map-868x1024.jpg',
      itemType: '',
    ),
    Content(
      itemId: 6,
      itemName: 'Uttharakhand',
      description: '',
      price: 0,
      thumbnailUrl:
          'https://www.burningcompass.com/countries/india/maps/uttarakhand-outline-map.jpg',
      itemType: '',
    ),
  ];
  TextEditingController searchController = TextEditingController();
  String selectedItemId = '';

  @override
  void initState() {
    super.initState();
    searchController.addListener(_filterStates);
  }

  void _filterStates() {
    String query = searchController.text.toLowerCase();
  }

  @override
  void dispose() {
    searchController.removeListener(_filterStates);
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: appLocalization.selectState,
      ),
      body: Column(
        children: [
          SearchWidget(
            searchController: searchController,
            onSearch: (query) {
              _filterStates();
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredStateList.length,
              itemBuilder: (context, index) {
                final item = filteredStateList[index];
                return Container(
                  margin:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          item.thumbnailUrl ?? '',
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) {
                            return const Center(
                                child: CircularProgressIndicator());
                          },
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Text(
                          item.itemName ?? '',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF363B4B),
                          ),
                        ),
                      ),
                      Radio<String>(
                        value: item.itemId.toString(),
                        groupValue: selectedItemId,
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              selectedItemId = value;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: CommonElevatedButton(
              label: appLocalization.apply,
              isDisable: true,
            ),
          ),
        ],
      ),
    );
  }
}
