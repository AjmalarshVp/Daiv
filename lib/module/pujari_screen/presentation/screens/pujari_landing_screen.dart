import 'package:daiv/module/pujari_screen/presentation/widgets/pujari_landing_widget.dart'; // Import the PujariLandingWidget
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';

class PujariLandingScreen extends StatefulWidget {
  @override
  _PujariLandingScreenState createState() => _PujariLandingScreenState();
}

final List<Map<String, dynamic>> dynamicList = [
  {
    'title': 'Homa',
    'firstImage': AssetsPath.saraswati,
    'secondImage': AssetsPath.saraswati2,
    'firstButtonLabel': 'Saraswati Homa',
    'secondButtonLabel': 'Saraswati Homa',
  },
  {
    'title': 'Festival Puja',
    'firstImage': AssetsPath.ganeshahoma,
    'secondImage': AssetsPath.saraswati2,
    'firstButtonLabel': 'Ganesha Puja',
    'secondButtonLabel': 'Saraswati Homa',
  },
  {
    'title': 'Samskara',
    'firstImage': AssetsPath.namakaran,
    'secondImage': AssetsPath.namakaran,
    'firstButtonLabel': 'namakaranam',
    'secondButtonLabel': 'jatakaranam',
  },
  {
    'title': 'Shradh',
    'firstImage': AssetsPath.shradh1,
    'secondImage': AssetsPath.shradh2,
    'firstButtonLabel': 'Shradh',
    'secondButtonLabel': 'Shradh',
  },
];

class _PujariLandingScreenState extends State<PujariLandingScreen> {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(title: 'Pujari Landing'),
      body: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AssetsPath.bg),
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
