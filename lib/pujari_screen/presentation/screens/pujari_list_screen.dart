import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:flutter/material.dart';
import '../../../utils/constants/assets_path.dart';
import '../arguments/puja_list_args.dart';
import '../widgets/pujari_list_widget.dart';

class PujariListLandingScreen extends StatefulWidget {
  PujariListLandingScreen({super.key, required this.args});
  final PoojatypeArgs args;
  @override
  _PujariListLandingScreenState createState() => _PujariListLandingScreenState();
}

class _PujariListLandingScreenState extends State<PujariListLandingScreen> {
  final List<Map<String, String>> pujariItems = [
    {"image": AssetsPath.sacred, "buttonName": "Read Now"},
    {"image": AssetsPath.indra, "buttonName": "Explore More"},
    {"image": AssetsPath.vedaa, "buttonName": "Learn More"},
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.args.categoryName,
      ),
      body: SafeArea(
        child: Container(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                runSpacing: 25.0,
                children: pujariItems.map((item) {
                  return Container(
                    color: Colors.white, // Add container background for each item
                    child: PujariListWidget(
                      firstImage: item['image'] ?? '',
                      secondImage: item['image'] ?? '',
                      firstButtonLabel: item['buttonName'] ?? '',
                      secondButtonLabel: item['buttonName'] ?? '',
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
