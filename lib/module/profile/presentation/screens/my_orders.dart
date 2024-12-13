import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../widgets/order_card.dart';

class MyOrders extends StatefulWidget {
  const MyOrders({super.key});

  @override
  State<MyOrders> createState() => _MyOrdersState();
}

class _MyOrdersState extends State<MyOrders> {
  late String selectedType;

  final List<DataModel> dataList = [
    DataModel(
      title: 'Seva',
      subtitle1: "Nagraha Temple",
      subtitle2: 'End of adversities & diseases',
      status: 'Successful',
      location: 'Varanasi',
    ),
    DataModel(
      title: 'Pujari Booked',
      subtitle1: 'Shankar Ji (7yrs experience)',
      subtitle2: 'Satya Narayana  Puja',
      status: 'Pending',
      location: null,
    ),
    DataModel(
      title: 'Store',
      subtitle1: 'Diwali Puja Kit',
      subtitle2: 'Qty:2',
      status: 'Pending',
      location: null,
    ),
    DataModel(
      title: 'Seva',
      subtitle1: "Marudamalai",
      subtitle2: 'Love & Marriage',
      status: 'Successful',
      location: 'Varanasi',
    ),
    DataModel(
      title: 'Puja Order',
      subtitle1: "Shiva Temple",
      subtitle2: 'Cancellation Request',
      status: 'Cancelled',
      location: 'Kolkata',
    ),
  ];

  @override
  void initState() {
    super.initState();
    selectedType = 'All'; // Default value for selectedType
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      key: widget.key,
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: "My Order",
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AssetsPath.bg),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Column(
              children: [
                30.hGap,
                Container(
                  height: 60,
                  // padding: const EdgeInsets.all(1),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // All button
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = 'All';
                            });
                          },
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              foregroundColor: selectedType == 'All'
                                  ? Colors.white
                                  : Colors.black,
                              backgroundColor: selectedType == 'All'
                                  ? Colors.white
                                  : Colors.transparent,
                              elevation: selectedType == 'All' ? 5 : 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              side: BorderSide(
                                color: selectedType == 'All'
                                    ? Colors.white
                                    : Colors.transparent,
                              ),
                            ),
                            onPressed: () {
                              setState(() {
                                selectedType = 'All';
                              });
                            },
                            child: TextWidget(
                              textContent: "All",
                              tStyle: style.regular9!.copyWith(
                                color: selectedType == 'All'
                                    ? Color(0xffAE6F29)
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Successful button
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = 'Successful';
                            });
                          },
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              foregroundColor: selectedType == 'Successful'
                                  ? Colors.white
                                  : Colors.black,
                              backgroundColor: selectedType == 'Successful'
                                  ? Colors.white
                                  : Colors.transparent,
                              elevation: selectedType == 'Successful' ? 5 : 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              side: BorderSide(
                                color: selectedType == 'Successful'
                                    ? Colors.white
                                    : Colors.transparent,
                              ),
                            ),
                            onPressed: () {
                              setState(() {
                                selectedType = 'Successful';
                              });
                            },
                            child: TextWidget(
                              textContent: "Successful",
                              tStyle: style.regular9!.copyWith(
                                color: selectedType == 'Successful'
                                    ? Color(0xffAE6F29)
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Pending button
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = 'Pending';
                            });
                          },
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              foregroundColor: selectedType == 'Pending'
                                  ? Colors.white
                                  : Colors.black,
                              backgroundColor: selectedType == 'Pending'
                                  ? Colors.white
                                  : Colors.transparent,
                              elevation: selectedType == 'Pending' ? 5 : 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              side: BorderSide(
                                color: selectedType == 'Pending'
                                    ? Colors.white
                                    : Colors.transparent,
                              ),
                            ),
                            onPressed: () {
                              setState(() {
                                selectedType = 'Pending';
                              });
                            },
                            child: TextWidget(
                              textContent: "Pending",
                              tStyle: style.regular9!.copyWith(
                                color: selectedType == 'Pending'
                                    ? Color(0xffAE6F29)
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Cancelled button
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = 'Cancelled';
                            });
                          },
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              foregroundColor: selectedType == 'Cancelled'
                                  ? Colors.white
                                  : Colors.black,
                              backgroundColor: selectedType == 'Cancelled'
                                  ? Colors.white
                                  : Colors.transparent,
                              elevation: selectedType == 'Cancelled' ? 5 : 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              side: BorderSide(
                                color: selectedType == 'Cancelled'
                                    ? Colors.white
                                    : Colors.transparent,
                              ),
                            ),
                            onPressed: () {
                              setState(() {
                                selectedType = 'Cancelled';
                              });
                            },
                            child: TextWidget(
                              textContent: "Cancelled",
                              tStyle: style.regular9!.copyWith(
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                24.hGap,

                // Display Cards Based on Status
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                      ),
                      child: Column(
                        children: _getFilteredOrders().map((order) {
                          return Column(
                            children: [
                              MyOrderCard(data: order),
                              SizedBox(height: 12),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Filter orders based on selectedType
  List<DataModel> _getFilteredOrders() {
    if (selectedType == 'All') {
      return dataList;
    } else {
      return dataList.where((order) => order.status == selectedType).toList();
    }
  }
}
