import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/module/seva/arguments/seva_arguments.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/presentation/screens/donation_screen.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../data/explore_temple.dart';
import '../../data/temple_details.dart';
import '../widgets/book_seva_widget.dart';

import '../widgets/temple_details_widget.dart';
import '../widgets/temple_widgets.dart';
import 'explore_temple.dart';

class ExploreTempleScreen extends StatefulWidget {
  final SevaArgs sevaArgs;

  const ExploreTempleScreen({super.key, required this.sevaArgs});

  @override
  State<ExploreTempleScreen> createState() => _ExploreTempleScreenState();
}

class _ExploreTempleScreenState extends State<ExploreTempleScreen> {
  final List<ExploreTemple> templeImages = [
    ExploreTemple(image: 'assets/png/meenakshi_temple.png'),
    ExploreTemple(image: 'assets/png/arati.png'),
    ExploreTemple(image: 'assets/png/archanaseva.png'),
    ExploreTemple(image: 'assets/png/annadaan.png'),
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
  double totalAmount = 3600.0;
  int itemCount = 3;
  bool isExpanded = false;

  @override
  void initState() {
    if (widget.sevaArgs.filterValue.isNotEmpty) {}
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: SevaBloc(),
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
                onJoinPressed: () {
                },
              ),
              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: BookSevaWidget(
                  args: SevaArgs(filterValue: widget.sevaArgs.filterValue),
                  // isFilter: true,
                ),
              ),
            ],
          ),
        ),
        // bottomNavigationBar: BlocBuilder<SevaBloc, SevaState>(
        //   builder: (context, state) {
        //     // bool buttonValue =
        //     //     state is ProceedButtonState ? state.isChange : false;
        //     String amount = state is ProceedButtonState ? state.amount : "";
        //     List<Map<String, int>> donationList =
        //         state is ProceedButtonState ? state.donationList : [];
        //     return donationList.isNotEmpty
        //         ? Row(
        //             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //             children: [
        //               Container(
        //                 height: 90,
        //                 width: MediaQuery.of(context).size.width / 2,
        //
        //                 child: ListView.builder(itemBuilder: (context, index) => Column(children: [
        //                   Text(donationList[index].values.toString()),
        //                   Text(donationList[index].keys.toString()),
        //                 ],),)
        //               ),
        //               CommonElevatedButton(
        //                 width: MediaQuery.of(context).size.width / 2,
        //                 label: "Proceed",
        //                 bgColor: const Color(0xFFAE6F29),
        //                 onPressed: () {},
        //               )
        //             ],
        //           )
        //         : Container(
        //             height: 90,
        //             padding: const EdgeInsets.symmetric(vertical: 10),
        //             decoration: BoxDecoration(
        //               color: Colors.white,
        //               borderRadius: BorderRadius.circular(15),
        //             ),
        //             child: Padding(
        //               padding: const EdgeInsets.symmetric(
        //                   horizontal: 10, vertical: 3),
        //               child: CommonElevatedButton(
        //                 label: 'Proceed',
        //                 bgColor: Colors.grey,
        //                 onPressed: () {},
        //               ),
        //             ),
        //           );
        //   },
        // ),

        bottomNavigationBar: BlocBuilder<SevaBloc, SevaState>(
          builder: (context, state) {
            String amount = state is ProceedButtonState ? state.amount : "";
            List<Map<String, int>> donationList =
                state is ProceedButtonState ? state.donationList : [];

            return donationList.isNotEmpty
                ? Container(
                    height: 100.0,
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20.0, vertical: 6.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Text(
                                    '₹ $amount',
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  // SizedBox(width: 8),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isExpanded = !isExpanded;
                                      });
                                    },
                                    child: Icon(
                                      isExpanded
                                          ? Icons.keyboard_arrow_up
                                          : Icons.keyboard_arrow_down,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                '${donationList.length} Items',
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.grey),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: CommonElevatedButton(
                              label: 'Proceed',
                              color: Colors.white,
                              width: 200,
                              height: 55,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                //
                // Row(
                //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //         children: [
                //           Container(
                //             height: 90,
                //             width: MediaQuery.of(context).size.width / 2,
                //             color: Colors.red,
                //             child: ListView.builder(itemBuilder: (context, index) => Column(children: [
                //               Text(donationList[index].values.toString()),
                //               Text(donationList[index].keys.toString()),
                //             ],),)
                //           ),
                //           CommonElevatedButton(
                //             width: MediaQuery.of(context).size.width / 2,
                //             label: "Proceed",
                //             bgColor: const Color(0xFFAE6F29),
                //             onPressed: () {},
                //           )
                //         ],
                //       )
                : Container(
                    height: 90,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 3),
                      child: CommonElevatedButton(
                        label: 'Proceed',
                        bgColor: Colors.grey,
                        onPressed: () {},
                      ),
                    ),
                  );
          },
        ),
      ),
    );
  }
}
