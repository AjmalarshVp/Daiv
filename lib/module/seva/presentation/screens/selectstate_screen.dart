import 'package:daiv/module/seva/data/seva_model.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:daiv/module/seva/data/seva_module.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/search_widget.dart';

class StateListScreen extends StatefulWidget {
  const StateListScreen({super.key});

  @override
  StateListScreenState createState() => StateListScreenState();
}

class StateListScreenState extends State<StateListScreen> {
  List<Content> filteredStateList = [];
  TextEditingController searchController = TextEditingController();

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
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Select State',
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
                return SevaModuleWidget(
                  seva: filteredStateList[index],
                  isSelected: false,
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
