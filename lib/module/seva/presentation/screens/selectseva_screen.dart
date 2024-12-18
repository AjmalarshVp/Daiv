import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/module/seva/arguments/seva_arguments.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:daiv/module/seva/data/seva_module.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/search_widget.dart';
import 'package:go_router/go_router.dart';

class SevaListScreen extends StatefulWidget {
  const SevaListScreen({super.key});

  @override
  SevaListScreenState createState() => SevaListScreenState();
}

class SevaListScreenState extends State<SevaListScreen> {
  final List<Seva> sevaList = [
    Seva(name: 'Archana Seva', image: 'assets/png/archanaseva.png'),
    Seva(name: 'Abhishekam Seva', image: 'assets/png/abhishekaseva.png'),
    Seva(name: 'Alankara Seva', image: 'assets/png/alankaraseva.png'),
    Seva(name: 'Bhajana Seva', image: 'assets/png/bhajanaseva.png'),
    Seva(name: 'Utsavam Seva', image: 'assets/png/utsavaseva.png'),
    Seva(name: 'Renovation Seva', image: 'assets/png/renovationseva.png'),
  ];

  List<Seva> filteredSevaList = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredSevaList = sevaList;
    searchController.addListener(_filterSevas);
  }

  void _filterSevas() {
    String query = searchController.text.toLowerCase();
    setState(() {
      filteredSevaList = sevaList
          .where((seva) => seva.name.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    searchController.removeListener(_filterSevas);
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Select Seva',
      ),
      body: Column(
        children: [
          SearchWidget(
            searchController: searchController,
            onSearch: (query) {
              _filterSevas();
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredSevaList.length,
              itemBuilder: (context, index) {
                return SevaModuleWidget(seva: filteredSevaList[index]);
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.0),
            child: CommonElevatedButton(
              label: 'Apply',
              onPressed: () {
                context.push(
                  Routes.exploreTemple,
                  extra: SevaArgs(
                    filterValue: [
                      'Seva',
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
