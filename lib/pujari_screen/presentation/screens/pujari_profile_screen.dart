import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../utils/common_widgets/custom_app_bar.dart';
import '../../../utils/common_widgets/custom_button.dart';
import '../../../utils/common_widgets/custom_scaffold.dart';
import '../../../utils/constants/assets_path.dart';
import '../../../utils/constants/routes_name.dart';
import '../arguments/my_cart_pujari_args.dart';
import '../widgets/choose_preferance_widget.dart';
import '../widgets/photovedio_widget.dart';
import '../widgets/pujari_profile_widget.dart';
import '../arguments/select_pujari_args.dart';
import '../widgets/recommand_puja_samagri_widget.dart';

class PujariProfileScreen extends StatefulWidget {
  final SelectPujariArgs args;

  const PujariProfileScreen({Key? key, required this.args,}) : super(key: key);

  @override
  State<PujariProfileScreen> createState() => _PujariProfileScreenState();
}

final List<Map<String, dynamic>> details = [
  {
    'aboutText': 'These high-performance leggings feature a premium moisture-wicking fabric that keeps you dry and comfortable.',
  },
];

final List<Map<String, dynamic>> category = [
  {
    'headline1': 'Language Known',
    'headline2': 'Rituals Known',
    'headline3': 'Rituals Known',
    'texts': ['Sandhya Vandanam', 'Ganesh Puja', 'Diwali Puja', 'Lakshmi Puja', 'Kuber Puja','Rudra Abhishek','Maha Mrityunjaya Jaap','Office Inauguration','Vastu Shanti for office spaces','Navagraha  Shanti'], // Add your texts here
    'rituals': ['Homa', 'Festive Puja', 'Samskara',],
    'languages': ['Kannada', 'Tamil', 'Telugu', ],

  },
];

final dynamicItems = [
  {'prize': '₹ 1999', 'name': 'With Samagri'},
  {'prize': '₹ 999', 'name': 'Without Samagri'},
];


final List<Map<String, dynamic>> products = [
  {
    'name': 'Diwali Puja kit',
    'rating': 5,
    'price': '₹800',
    'image': AssetsPath.diwalikit,
    'productRating':'4.9 ratings'

  },
  {
    'name': 'Festive Rangoli',
    'rating': 5,
    'price': '₹800',
    'image': AssetsPath.diwalikit,
    'productRating':'4.9 ratings',
  },
];

final List<String> imageList = [
  AssetsPath.photovedio,
  AssetsPath.photovedio,
  AssetsPath.photovedio,
  AssetsPath.photovedio,
  AssetsPath.photovedio,
  AssetsPath.photovedio,
];

class _PujariProfileScreenState extends State<PujariProfileScreen> {
  String selectedPreference = "Without Samagri";
  String selectedPrize = '0';
  void initState() {
    super.initState();

    if (dynamicItems.isNotEmpty) {
      selectedPrize = dynamicItems[1]['prize'] ?? '0';
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Pujari Profile',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PujariProfileWidget(
                    imagePath: widget.args.imagepath,
                    productName: widget.args.pujariName,
                    ratings: widget.args.ratings,
                    experiance: widget.args.experiance,
                    place: widget.args.place,
                    aboutText: details[0]['aboutText']!,
                    headline1: category[0]['headline1'],
                    headline2: category[0]['headline2'],
                    headline3: category[0]['headline3'],
                    texts: category[0]['texts'],
                    rituals: category[0]['rituals'],
                    languages: category[0]['languages'], about: 'About',
                  ),
                  const Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      'Photos & Videos',
                      style: TextStyle(
                        fontFamily: 'Cabinet Grotesk',
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 1),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Wrap(
                      spacing: 4,
                      runSpacing: 12.0,
                      alignment: WrapAlignment.start,
                      children: List.generate(
                        imageList.length,
                            (index) => PhotoVideoWidget(
                          image: imageList[index],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                  const Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      'Choose Preferance',
                      style: TextStyle(
                        fontFamily: 'Cabinet Grotesk',
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Wrap(
                        alignment: WrapAlignment.start,
                        spacing: 18,
                        runSpacing: 10,
                        children: dynamicItems.map((item) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16.0, top: 16.0), // Vertical padding
                            child: CreatePreferWidget(
                              prize: item['prize'] ?? '0',
                              name: item['name'] ?? '',
                              isSelected: selectedPreference == item['name'],
                              onSelected: () {
                                setState(() {
                                  selectedPreference = item['name']!;
                                  selectedPrize = item['prize']!;
                                });
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  if (selectedPreference == "With Samagri") ...[
                    const Padding(
                      padding: EdgeInsets.only(left: 16, bottom: 16, top: 16),
                      child: Text(
                        'Recommended Puja Samagri',
                        style: TextStyle(
                          fontFamily: 'Cabinet Grotesk',
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 100,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 12.0, left: 8),
                            child: SimilarProducts(
                              productName: products[index]['name']!,
                              rating: products[index]['rating']!,
                              productPrize: products[index]['price']!,
                              image: products[index]['image']!,
                              productRating: products[index]['productRating']!,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                  SizedBox(height: 16,),
                  Padding(
                    padding: const EdgeInsets.only(left: 16,bottom: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 102,
                          height: 46,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'You Pay',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                selectedPrize,
                                style:  const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Container(
                          width: 255,
                          height: 55,
                          child: CommonElevatedButton(
                            onPressed: () {
                              print("Button pressed: Navigating to MyCartPujariScreen");
                              context.push(
                                Routes.MyCartPujariScreen,
                                extra: MyCartPujariArgs(
                                  imagepath: widget.args.imagepath,
                                  pujariName: widget.args.pujariName,
                                  selectedPrize: selectedPrize,
                                  selectedPreference: selectedPreference,
                                ),
                              );
                            },
                            label: 'Validity Selection',
                          ),

                        ),
                      ],
                    ),
                  )
                ]
            ),
          ),
        ),
      ),
    );
  }
}