import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/module/seva/arguments/seva_arguments.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/seva_temple_screen_args.dart';
import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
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
import '../widgets/donation_items_widget.dart';
import '../widgets/temple_details_widget.dart';
import '../widgets/temple_widgets.dart';

class SevaTempleScreen extends StatefulWidget {
  final SevaTempleScreenArgs sevaArgs;

  const SevaTempleScreen({super.key, required this.sevaArgs});

  @override
  State<SevaTempleScreen> createState() => _SevaTempleScreenState();
}

class _SevaTempleScreenState extends State<SevaTempleScreen> {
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
  bool isExpanded = false;

  void _toggleBottomSheet() {
    setState(() {
      isExpanded = !isExpanded;
    });
  }

  @override
  void initState() {
    // if (widget.sevaArgs.filterValue.isNotEmpty) {}
    super.initState();
  }

  TempleWithSevasModel? templeWithSevas;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: SevaBloc(SevaRepositoryImpl()),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(
          title: widget.sevaArgs.temple.templeName ?? '',
        ),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  TempleImage(
                    templeImages: [
                      widget.sevaArgs.temple.templeThumbnailUrl ?? ''
                    ],
                  ),
                  const SizedBox(height: 5),
                  if (templeWithSevas != null)
                    Column(
                      children: [
                        TempleDetailsWidget(
                          temple: templeWithSevas!,
                          onJoinPressed: () {},
                        ),
                        const SizedBox(height: 5),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: BookSevaWidget(
                            args: SevaArgs(sevaItemId: ''),
                            // isFilter: true,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            if (isExpanded)
              Align(
                alignment: Alignment.bottomCenter,
                child: BlocBuilder<SevaBloc, SevaState>(
                  builder: (context, state) {
                    // Get the donation list from the state
                    List<Map<String, dynamic>> donationList =
                        state is ProceedButtonState ? state.donationList : [];

                    double sheetHeight;
                    if (donationList.length == 1) {
                      sheetHeight = MediaQuery.of(context).size.height * 0.3;
                    } else if (donationList.length == 2) {
                      sheetHeight = MediaQuery.of(context).size.height * 0.5;
                    } else {
                      sheetHeight = MediaQuery.of(context).size.height * 0.7;
                    }

                    return Container(
                      height: sheetHeight,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 12.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Text(
                                  "Review",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isExpanded = false;
                                    });
                                  },
                                  child: CustomSvgIcons(
                                    icon: SvgIcons.closeIcon,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 5),
                          Expanded(
                            child: BlocBuilder<SevaBloc, SevaState>(
                              builder: (context, state) {
                                String amount = state is ProceedButtonState
                                    ? state.amount
                                    : "";
                                List<Map<String, dynamic>> donationList =
                                    state is ProceedButtonState
                                        ? state.donationList
                                        : [];

                                if (donationList.isNotEmpty) {
                                  return ListView.builder(
                                    itemCount: donationList.length,
                                    itemBuilder: (context, index) {
                                      final item = donationList[index];
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16.0, vertical: 8.0),
                                        child: DonationItemCard(
                                          title: item.keys
                                                  .toString()
                                                  .replaceAll(
                                                      RegExp(r'[()]'), '') ??
                                              'itemName',
                                          itemName: item.keys
                                                  .toString()
                                                  .replaceAll(
                                                      RegExp(r'[()]'), '') ??
                                              'itemName',
                                          amount:
                                              '₹ ${item.values.toString().replaceAll(RegExp(r'[()]'), '') ?? 'itemName'}',
                                          onAddMorePressed: () {
                                            print(
                                                '₹ ${item.values.toString()}');
                                          },
                                        ),
                                      );
                                    },
                                  );
                                } else {
                                  return const Center(
                                    child: Text(
                                      'No donation items added',
                                      style: TextStyle(
                                          fontSize: 16, color: Colors.grey),
                                    ),
                                  );
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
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
                                    '₹ ${amount}',
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  GestureDetector(
                                    onTap: _toggleBottomSheet,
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
                              onPressed: () {
                                context.push(Routes.newDetailsScreen);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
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
