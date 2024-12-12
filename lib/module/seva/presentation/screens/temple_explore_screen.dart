import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_landing_explore_widget.dart';
import 'package:daiv/module/seva_filter/presentation/screen/widgets/sort_filter_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../data/temple_explore_model.dart';
import '../widgets/temple_explore_widget.dart';

class TempleExploreScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final List<Temple> temples = [
      Temple(
          name: 'Shri Ram Mandir',
          image: 'assets/png/shri_ram_mandir.png',
          deity: 'Lord Ram',
          rating: 4.8,
          location: 'Varanasi',
          icon: 'heart.svg'),
      Temple(
          name: 'Brahadeshwara Temple',
          image: 'assets/png/brahadeshwara_temple.png',
          deity: 'Lord Shiva',
          rating: 4.7,
          location: 'Thanjavur, Tamil Nadu',
          icon: 'heart.svg'),
      Temple(
          name: 'Meenakshi Amman Temple',
          image: 'assets/png/meenakshi_amman_temple.png',
          deity: 'Goddess Meenakshi',
          rating: 4.9,
          location: 'Madurai, Tamil Nadu',
          icon: 'heart.svg'),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: CustomSvgIcons(icon: SvgIcons.back_arrow),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Explore Temples',
          style: TextStyle(
            color: Color(0xFF363B4B), // Title color
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: CustomSvgIcons(icon: SvgIcons.searchIcon),
            onPressed: () {},
          ),
          SizedBox(width: 0.01),
          IconButton(
            icon: CustomSvgIcons(icon: SvgIcons.notificationIcon),
            onPressed: () {},
          ),
          SizedBox(width: 0.01),
          IconButton(
            icon: CustomSvgIcons(icon: SvgIcons.cart_icon),
            onPressed: () {},
          ),
          SizedBox(width: 0.1),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AssetsPath.bg),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(children: [
          Expanded(
            child: ListView.builder(
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                itemCount: temples.length,
                itemBuilder: (context, index) {
                  final temple = temples[index];
                  return GestureDetector(
                    onTap: () {
                      context.push(Routes.exploreTemple);
                    },
                    child: Container(
                        margin: EdgeInsets.symmetric(vertical: 10),
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              blurRadius: 5,
                              spreadRadius: 2,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.asset(
                                        temple.image,
                                        width: double.infinity,
                                        height: 190,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Positioned(
                                      right: 10,
                                      top: 10,
                                      child: IconButton(
                                        icon: CustomSvgIcons(
                                            icon: SvgIcons.heartIcon),
                                        onPressed: () {},
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      temple.name,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF363B4B),
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Row(
                                      children: [
                                        Text(
                                          " ${temple.deity}",
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Row(
                                          children: [
                                            CustomSvgIcons(
                                                icon: SvgIcons.starIcon),
                                            SizedBox(width: 5),
                                            Text(
                                              "${temple.rating} Ratings",
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.grey[500],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    Row(
                                      children: [
                                        CustomSvgIcons(
                                            icon: SvgIcons.location_icon),
                                        SizedBox(width: 5),
                                        Text(
                                          temple.location,
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ))),
                  );
                }),
          ),
        ]),
      ),
      bottomNavigationBar: const FilterAndSortingWidget(),
    );
    ;
  }
}
