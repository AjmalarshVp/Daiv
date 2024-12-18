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
  final List<Seva> stateList = [
    Seva(name: 'Jammu and Kashmir', image: 'assets/png/jammu.png'),
    Seva(name: 'Himachal Pradesh', image: 'assets/png/himachal.png'),
    Seva(name: 'Punjab', image: 'assets/png/punjab.png'),
    Seva(name: 'Haryana', image: 'assets/png/haryana.png'),
    Seva(name: 'Uttarakhand', image: 'assets/png/uttarakhand.png'),
    Seva(name: 'Uttar Pradesh', image: 'assets/png/uttar_pradesh.png'),
    Seva(name: 'Rajasthan', image: 'assets/png/rajasthan.png'),
    Seva(name: 'Gujarat', image: 'assets/png/gujarat.png'),
    Seva(name: 'Maharastra', image: 'assets/png/maharastra.png'),
    Seva(name: 'Goa', image: 'assets/png/goa.png'),
    Seva(name: 'Madhya Pradesh', image: 'assets/png/madhya_pradesh.png'),
    Seva(name: 'Chattisgarh', image: 'assets/png/chattisgarh.png'),
    Seva(name: 'Bihar', image: 'assets/png/bihar.png'),
    Seva(name: 'Jarkhand', image: 'assets/png/jarkhand.png'),
    Seva(name: 'West Bengal', image: 'assets/png/west_bengal.png'),
    Seva(name: 'Odisha', image: 'assets/png/odisha.png'),
    Seva(name: 'Arunachal Pradesh', image: 'assets/png/arunachal_pradesh.png'),

  ];

  List<Seva> filteredStateList = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredStateList = stateList;
    searchController.addListener(_filterStates);
  }

  void _filterStates() {
    String query = searchController.text.toLowerCase();
    setState(() {
      filteredStateList = stateList
          .where((state) => state.name.toLowerCase().contains(query))
          .toList();
    });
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
                return SevaModuleWidget(seva: filteredStateList[index]);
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
