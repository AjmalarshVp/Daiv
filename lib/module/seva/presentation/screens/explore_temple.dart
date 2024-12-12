import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:flutter/material.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../data/explore_temple.dart';
import '../../data/temple_details.dart';
import '../widgets/book_seva_widget.dart';
import '../widgets/changenotifier.dart';
import '../widgets/seva_dropdown_widget.dart';
import '../widgets/temple_details_widget.dart';
import '../widgets/temple_widgets.dart';
import 'explore_temple.dart';
import 'package:provider/provider.dart';


class ExploreTempleScreen extends StatefulWidget {
  const ExploreTempleScreen({super.key});

  @override
  State<ExploreTempleScreen> createState() => _ExploreTempleScreenState();
}

class _ExploreTempleScreenState extends State<ExploreTempleScreen> {
  final List<ExploreTemple> templeImages = [
    ExploreTemple(image: 'assets/png/meenakshi_temple.png'),
    ExploreTemple(image: 'assets/png/meenakshi_temple.png'),
    ExploreTemple(image: 'assets/png/meenakshi_temple.png'),
    ExploreTemple(image: 'assets/png/meenakshi_temple.png'),
  ];

  final List<TempleDetails> templeDetails = [
    TempleDetails(
      templeName: 'Meenakshi Amman Temple',
      title: 'Dedicated to Goddess Meenakshi and Lord Shiva',
      description: 'The Meenakshi Temple complex is literally a city – one of the largest of its kind in India and undoubtedly one of the oldest too.',
      rating: 4.9,
      reviewCount: 2900,
    ),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Explore Temples',
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            TempleImage(temples: templeImages),
            SizedBox(height: 5),
            TempleDetailsWidget(
              templeDetails: templeDetails[0],
              onJoinPressed: () {},
            ),
            SizedBox(height: 5),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: BookSevaWidget(

            ),
            )
          ],
        ),
      ),
      bottomNavigationBar: Consumer<TextFieldStateNotifier>(
        builder: (context, notifier, child) {
          return Container(
            height: 90,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 3),
              child: CommonElevatedButton(
                label: 'Proceed',
                bgColor: notifier.isTextFieldActive ? Color(0xFFAE6F29) : Colors.grey,
                onPressed: notifier.isTextFieldActive
                    ? () {

                }
                    : null,
              ),
            ),
          );
        },
      ),

    );

  }
}
