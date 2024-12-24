import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';

import '../widgets/pujari_lp_widget.dart';

class PujariLandingScreen extends StatefulWidget {
  @override
  _PujariLandingScreenState createState() => _PujariLandingScreenState();
}

final List<Map<String, dynamic>> dynamicList = [
  {
    'title': 'Homa',
    'firstImage': AssetsPath.saraswati,
    'secondImage': AssetsPath.saraswati,
    'firstButtonLabel': 'Homa Details',
    'secondButtonLabel': 'Homa Booking',
  },
  {
    'title': 'Festival Puja',
    'firstImage': AssetsPath.festival,
    'secondImage': AssetsPath.saraswati,
    'firstButtonLabel': 'Ganesha Puja',
    'secondButtonLabel': 'Saraswati Homa',
  },
  {
    'title': 'Samskara',
    'firstImage': AssetsPath.saraswati,
    'secondImage': AssetsPath.saraswati,
    'firstButtonLabel': 'Samskara Details',
    'secondButtonLabel': 'Samskara Booking',
  },
];

class _PujariLandingScreenState extends State<PujariLandingScreen> {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(title: 'Pujari Landing'),
      body: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height, // Full screen height
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AssetsPath.bg), // Replace with your image path
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image.asset(
                      AssetsPath.Group3,
                      height: 30,
                      width: 30,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(width: 5),
                    const Text(
                      'Explore puja types and book purohit',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: dynamicList.length,
                  itemBuilder: (context, index) {
                    return PujariLandingWidget(
                      title: dynamicList[index]['title'],
                      firstImage: dynamicList[index]['firstImage'],
                      secondImage: dynamicList[index]['secondImage'],
                      firstButtonLabel: dynamicList[index]['firstButtonLabel'],
                      secondButtonLabel: dynamicList[index]
                          ['secondButtonLabel'],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
