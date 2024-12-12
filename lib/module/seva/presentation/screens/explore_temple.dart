import 'package:daiv/module/seva/presentation/bloc/seva_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
      description:
          'The Meenakshi Temple complex is literally a city – one of the largest of its kind in India and undoubtedly one of the oldest too.',
      rating: 4.9,
      reviewCount: 2900,
    ),
  ];
  bool buttonValue = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SevaBloc(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(
          title: 'Explore Temples',
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              TempleImage(temples: templeImages),
              const SizedBox(height: 5),
              TempleDetailsWidget(
                templeDetails: templeDetails[0],
                onJoinPressed: () {},
              ),
              const SizedBox(height: 5),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: BookSevaWidget(),
              )
            ],
          ),
        ),
        bottomNavigationBar: BlocBuilder<SevaBloc, SevaState>(
          builder: (context, state) {
            bool buttonValue =
                state is ChangeButtonState ? state.isChange : false;

            return Container(
              height: 90,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                child: CommonElevatedButton(
                  label: 'Proceed',
                  bgColor: buttonValue ? const Color(0xFFAE6F29) : Colors.grey,
                  onPressed: () {},
                ),
              ),
            );
          },
        ),

        // BlocListener<SevaBloc, SevaState>(
        //   listener: (context, state) {
        //     if (state is ChangeButtonState) {
        //       buttonValue = state.isChange;
        //     }
        //   },
        //   child:
        //
        //   BlocBuilder<SevaBloc, SevaState>(
        //     builder: (context, state) {
        //       return Container(
        //         height: 90,
        //         padding: const EdgeInsets.symmetric(vertical: 10),
        //         decoration: BoxDecoration(
        //           color: Colors.white,
        //           borderRadius: BorderRadius.circular(15),
        //         ),
        //         child: Padding(
        //           padding:
        //               const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        //           child: CommonElevatedButton(
        //             label: 'Proceed',
        //             bgColor:
        //                 buttonValue ? const Color(0xFFAE6F29) : Colors.grey,
        //             onPressed: () {},
        //           ),
        //         ),
        //       );
        //     },
        //   ),
        // ),
      ),
    );
  }
}
