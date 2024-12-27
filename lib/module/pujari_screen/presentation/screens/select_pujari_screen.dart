import 'package:daiv/module/pujari_screen/presentation/widgets/select_pujari_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';

import '../../../pujari_filter/widgets/pujari_sort_filter_widget.dart';
import '../../../seva_filter/presentation/screen/widgets/filter_widget.dart';
import '../../../store_filter/presentation/widgets/store_filter_widget.dart';

class SelectPujariScreen extends StatefulWidget {
  const SelectPujariScreen({Key? key}) : super(key: key);

  @override
  _SelectPujariScreenState createState() => _SelectPujariScreenState();
}

class _SelectPujariScreenState extends State<SelectPujariScreen> {
  final List<Map<String, String>> products = [
    {
      "image": AssetsPath.ramkishan,
      "text": "4.9 (1205)Ratings",
      "productName": "Ramkishan Ji",
      'experiance': 'Experiance : 8 years',
      'place': 'Bangalore',
    },
    {
      "image": AssetsPath.ramkishan2,
      "text": "4.9 (1205)Ratings",
      "productName": "Ramkishan Ji",
      'experiance': 'Experiance : 8 years',
      'place': 'Pune',
    },
    {
      "image": AssetsPath.ramkishan3,
      "text": "4.9 (1205)Ratings",
      "productName": "Ramkishan Ji",
      "amount": "50",
      'experiance': 'Experiance : 8 years',
      'place': 'Bangalore',
    },
    {
      "image": AssetsPath.ramkishan4,
      "text": "4.9 (1205) Ratings",
      "productName": "Ramkishan Ji",
      'experiance': 'Experiance: 8 years',
      'place': 'Pune',
    },
    {
      "image": AssetsPath.ramkishan2,
      "text": "4.9 (1205) Ratings",
      "productName": "Ramkishan Ji",
      'experiance': 'Experiance: 8 years',
      'place': 'Mumbai',
    },
    {
      "image": AssetsPath.ramkishan4,
      "text": "4.9 (1205)Ratings",
      "productName": "Ramkishan Ji",
      'experiance': 'Experiance: 8 years',
      'place': 'Bangalore',
    }
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Select Pujari',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 8, left: 8, right: 8),
            child: Center(
              child: Wrap(
                runSpacing: 20.0,
                spacing: 20.0,
                alignment: WrapAlignment.center,
                children: List.generate(
                  products.length,
                  (index) {
                    return SelectPujariWidget(
                      imagePath: products[index]['image']!,
                      categoryText: products[index]['text']!,
                      productName: products[index]['productName']!,
                      experiance: products[index]['experiance']!,
                      place: products[index]['place']!,
                    );
                  },
                ).toList(),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: const PujariSortFilterWidget(),
    );
  }
}
