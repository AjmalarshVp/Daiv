import 'package:daiv/module/pujari_screen/presentation/arguments/puja_details_args.dart';
import 'package:daiv/module/pujari_screen/presentation/arguments/puja_list_args.dart';
import 'package:daiv/module/pujari_screen/presentation/widgets/pujari_card_widget.dart';
import 'package:daiv/module/pujari_screen/presentation/widgets/pujari_sort_filter_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PujariListLandingScreen extends StatefulWidget {
  const PujariListLandingScreen({super.key, required this.args});
  final PujaListArgs args;

  @override
  PujariListLandingScreenState createState() => PujariListLandingScreenState();
}

class PujariListLandingScreenState extends State<PujariListLandingScreen> {
  late final List<Map<String, String>> pujariItems;

  @override
  void initState() {
    super.initState();
    pujariItems = _getPujariItemsBasedOnCategory(widget.args.categoryName);
  }

  Map<String, List<Map<String, String>>> categoryItems = {
    "Homa": [
      {
        "image": AssetsPath.saraswati2,
        "buttonName": "Ganesh Homa",
        'secondImage': AssetsPath.saraswati,
        "secondButtonLabel": "Ganesh",
      },
      {
        "image": AssetsPath.saraswati,
        "buttonName": "Explore More",
        'secondImage': AssetsPath.shradh1,
        "secondButtonLabel": "Explore",
      },
      {
        "image": AssetsPath.saraswati,
        "buttonName": "Learn More",
        'secondImage': AssetsPath.shradh1,
        "secondButtonLabel": "Learn",
      },
    ],
    "Festival Puja": [
      {
        "image": AssetsPath.ganeshahoma,
        "buttonName": "Ganesha puja",
        'secondImage': AssetsPath.shradh1,
        "secondButtonLabel": "Festival"
      },
      {
        "image": AssetsPath.shradh1,
        "buttonName": "Explore",
        'secondImage': AssetsPath.shradh1,
        "secondButtonLabel": "Learn"
      },
      {
        "image": AssetsPath.shradh2,
        "buttonName": "Namakaran",
        'secondImage': AssetsPath.shradh1,
        "secondButtonLabel": "Celebrate"
      },
    ],
    "Samskara": [
      {
        "image": AssetsPath.shradh1,
        "buttonName": "Lakshmi Puja",
        'secondImage': AssetsPath.shradh1,
        "secondButtonLabel": "Samskara"
      },
      {
        "image": AssetsPath.jatakaranam,
        "buttonName": "Durga Puja",
        'secondImage': AssetsPath.shradh1,
        "secondButtonLabel": "Durga"
      },
      {
        "image": AssetsPath.jatakaranam,
        "buttonName": "Puja Preparation",
        'secondImage': AssetsPath.shradh1,
        "secondButtonLabel": "Prepare"
      },
    ],
    "Shradh": [
      {
        "image": AssetsPath.shradh2,
        "buttonName": "Vedic Mantras",
        'secondImage': AssetsPath.shradh1,
        "secondButtonLabel": "Learn Mantras"
      },
      {
        "image": AssetsPath.shradh2,
        "buttonName": "Astrology",
        'secondImage': AssetsPath.shradh1,
        "secondButtonLabel": "Astrology"
      },
      {
        "image": AssetsPath.shradh1,
        "buttonName": "Vedic Teachings",
        'secondImage': AssetsPath.shradh1,
        "secondButtonLabel": "Teachings"
      },
    ],
  };

  List<Map<String, String>> _getPujariItemsBasedOnCategory(
      String categoryName) {
    return categoryItems[categoryName] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.args.categoryName,
      ),
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AssetsPath.bg),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: GridView.builder(
                padding: EdgeInsets.only(top: 5.h),
                itemCount: pujariItems.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,
                ),
                itemBuilder: (context, index) {
                  return PujariCardWidget(
                    assets: pujariItems[index]['image'] ?? '',
                    buttonName: pujariItems[index]['buttonName'] ?? '',
                    onTap: () {
                      context.push(
                        Routes.pujaDetailScreen,
                        extra: PoojadetailArgs(
                          pujaType: pujariItems[index]['buttonName'] ?? '',
                          imagePath: pujariItems[index]['secondImage'] ?? '',
                        ),
                      );
                    },
                    onButtonTap: () {},
                  );
                }),
          ),
        ),
      ),
      bottomNavigationBar: const FilterWidget(),
    );
  }
}
