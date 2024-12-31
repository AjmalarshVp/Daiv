import 'package:daiv/module/seva/arguments/seva_arguments.dart';
import 'package:daiv/module/seva/data/seva_model.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:daiv/module/seva/data/seva_module.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/search_widget.dart';
import 'package:go_router/go_router.dart';

class DonationListScreen extends StatefulWidget {
  const DonationListScreen({super.key});

  @override
  DonationListScreenState createState() => DonationListScreenState();
}

class DonationListScreenState extends State<DonationListScreen> {
  List<Content> filteredDonationList = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    searchController.addListener(_filterDonations);
  }

  void _filterDonations() {
    String query = searchController.text.toLowerCase();
  }

  @override
  void dispose() {
    searchController.removeListener(_filterDonations);
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Select Donation',
      ),
      body: Column(
        children: [
          SearchWidget(
            searchController: searchController,
            onSearch: (query) {
              _filterDonations();
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredDonationList.length,
              itemBuilder: (context, index) {
                return SevaModuleWidget(
                  item: filteredDonationList[index],
                  isSelected: false,
                  onSelectionChange: (v) {},
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: CommonElevatedButton(
              label: 'Apply',
              onPressed: () {
                context.push(
                  Routes.exploreTemple,
                  // extra: SevaArgs(
                  //   filterValue: ['Donation'],
                  // ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
