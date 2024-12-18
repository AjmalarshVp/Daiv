import 'package:daiv/module/seva/arguments/seva_arguments.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:daiv/module/seva/data/seva_module.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/search_widget.dart';
import 'package:go_router/go_router.dart';

class PrasadaListScreen extends StatefulWidget {
  const PrasadaListScreen({super.key});

  @override
  PrasadaListScreenState createState() => PrasadaListScreenState();
}

class PrasadaListScreenState extends State<PrasadaListScreen> {
  final List<Seva> prasadaList = [
    Seva(name: 'Ladoo', image: 'assets/png/ladoo.png'),
    Seva(name: 'Chakli', image: 'assets/png/chakli.png'),
    Seva(name: 'Tamarind Rice', image: 'assets/png/tamarind_rice.png'),
    Seva(name: 'Pongal', image: 'assets/png/pongal.png'),
    Seva(name: 'Boondi', image: 'assets/png/boondi.png'),
    Seva(name: 'Halwa', image: 'assets/png/halwa.png'),
    Seva(name: 'Curd Rice', image: 'assets/png/curd_rice.png'),
    Seva(name: 'Aval Ladoo', image: 'assets/png/aval_ladoo.png'),
    Seva(name: 'Lemon Rice', image: 'assets/png/lemon_rice.png'),
  ];

  List<Seva> filteredPrasadaList = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredPrasadaList = prasadaList;
    searchController.addListener(_filterPrasadas);
  }

  void _filterPrasadas() {
    String query = searchController.text.toLowerCase();
    setState(() {
      filteredPrasadaList = prasadaList
          .where((prasada) => prasada.name.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    searchController.removeListener(_filterPrasadas);
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Select Prasada',
      ),
      body: Column(
        children: [
          SearchWidget(
            searchController: searchController,
            onSearch: (query) {
              _filterPrasadas();
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredPrasadaList.length,
              itemBuilder: (context, index) {
                return SevaModuleWidget(seva: filteredPrasadaList[index]);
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
                  extra: SevaArgs(
                    filterValue: [
                      'Prasadam'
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
