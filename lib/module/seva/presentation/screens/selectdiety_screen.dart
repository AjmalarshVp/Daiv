import 'package:daiv/module/seva/data/seva_model.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:daiv/module/seva/data/seva_module.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/search_widget.dart';

class DeityListScreen extends StatefulWidget {
  const DeityListScreen({super.key});

  @override
  DeityListScreenState createState() => DeityListScreenState();
}

class DeityListScreenState extends State<DeityListScreen> {
  List<Content> filteredDeityList = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    searchController.addListener(_filterDeities);
  }

  void _filterDeities() {
    String query = searchController.text.toLowerCase();
  }

  @override
  void dispose() {
    searchController.removeListener(_filterDeities);
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Select Deity',
      ),
      body: Column(
        children: [
          SearchWidget(
            searchController: searchController,
            onSearch: (query) {
              _filterDeities();
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredDeityList.length,
              itemBuilder: (context, index) {
                return SevaModuleWidget(
                  item: filteredDeityList[index],
                  selectedItemId: '',
                  onSelectionChange: (v) {},
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: CommonElevatedButton(label: 'Apply'),
          ),
        ],
      ),
    );
  }
}
