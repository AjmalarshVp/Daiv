import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/module/seva/data/models/all_deity_model.dart' as deity;
import 'package:daiv/module/seva/data/models/seva_model.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:daiv/module/seva/presentation/widgets/search_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DeityListScreen extends StatefulWidget {
  const DeityListScreen({super.key, required this.allDeityData});
  final deity.AllDeityModel allDeityData;

  @override
  DeityListScreenState createState() => DeityListScreenState();
}

class DeityListScreenState extends State<DeityListScreen> {
  TextEditingController searchController = TextEditingController();
  String selectedId = '';
  List<deity.Content> allDeitiesList = [];

  @override
  void initState() {
    super.initState();
    allDeitiesList = widget.allDeityData.content;
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: appLocalization.selectDeity,
      ),
      body: Column(
        children: [
          SearchWidget(
            searchController: searchController,
            onSearch: (query) {
              setState(() {
                allDeitiesList = widget.allDeityData.content.where((deity) {
                  return deity.dietyName!
                      .toLowerCase()
                      .contains(query.toLowerCase());
                }).toList();
                print('all deities $allDeitiesList');
              });
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: allDeitiesList.length,
              itemBuilder: (context, index) {
                final item = allDeitiesList[index];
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
                          item.dietyUrl ?? '',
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
                          item.dietyName ?? '',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF363B4B),
                          ),
                        ),
                      ),
                      Radio<String>(
                        value: item.dietyName.toString(),
                        groupValue: selectedId,
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              selectedId = value;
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
              isDisable: selectedId.isEmpty,
              onPressed: () {
                context.push(
                  Routes.exploreTempleDietyStateScreen,
                  extra: selectedId,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
