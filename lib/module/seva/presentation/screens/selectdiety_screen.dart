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
  final List<Seva> deityList = [
    Seva(name: 'Saraswati', image: 'assets/png/saraswati.png'),
    Seva(name: 'Shiva', image: 'assets/png/shivaa.png'),
    Seva(name: 'Vishnu', image: 'assets/png/vishnu.png'),
    Seva(name: 'Durga', image: 'assets/png/durga.png'),
    Seva(name: 'Parvathi', image: 'assets/png/parvati.png'),
    Seva(name: 'Ganesh', image: 'assets/png/ganesh.png'),
    Seva(name: 'Krishna', image: 'assets/png/krishna.png'),
    Seva(name: 'Hanuman', image: 'assets/png/hanuman.png'),
    Seva(name: 'Ram', image: 'assets/png/ram.png'),
  ];

  List<Seva> filteredDeityList = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredDeityList = deityList;
    searchController.addListener(_filterDeities);
  }

  void _filterDeities() {
    String query = searchController.text.toLowerCase();
    setState(() {
      filteredDeityList = deityList
          .where((deity) => deity.name.toLowerCase().contains(query))
          .toList();
    });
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
                return SevaModuleWidget(seva: filteredDeityList[index]);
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
