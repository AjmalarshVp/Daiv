import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';

class GanapatiPujaScreen extends StatefulWidget {
  const GanapatiPujaScreen({super.key});

  @override
  State<GanapatiPujaScreen> createState() => _GanapatiPujaScreenState();
}

class _GanapatiPujaScreenState extends State<GanapatiPujaScreen> {
  // CHANGED: Two separate ValueNotifiers for start and end dates
  final ValueNotifier<String> startDate = ValueNotifier<String>('DD/MM/YYYY');
  final ValueNotifier<String> endDate = ValueNotifier<String>('DD/MM/YYYY');
  final ValueNotifier<int?> selectedShulk = ValueNotifier<int?>(null);
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  bool showFullDescription = false;

  // CHANGED: Simplified to pick only date (no time) but KEPT THE CUSTOM THEME
  Future<void> _pickDate(BuildContext context, bool isStartDate) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      helpText: isStartDate ? "Choose Start Date" : "Choose End Date",
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xffD0CBBD), // KEPT: Main color
              onPrimary: Colors.white, // KEPT: Text color on primary
              onSurface: Colors.black, // KEPT: Unselected text color
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xffAE6F29), // KEPT: Button color
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      // CHANGED: Format only as date without time
      final formattedDate = DateFormat("dd/MM/yyyy").format(pickedDate);

      if (isStartDate) {
        startDate.value = formattedDate;
      } else {
        endDate.value = formattedDate;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: "Ganapathi Puja",
        action: [
          CustomSvgIcons(
            icon: SvgIcons.searchIcon,
          ),
          10.wGap,
          CustomSvgIcons(
            icon: SvgIcons.heart,
          ),
          10.wGap,
          CustomSvgIcons(
            icon: SvgIcons.cart_icon,
          ),
          15.wGap,
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🪔 Ganapati Image
              SizedBox(
                height: 220,
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  children: [
                    Image.asset("assets/png/ganeshahoma.png"),
                    Image.asset("assets/png/ganeshahoma.png"),
                    Image.asset("assets/png/ganeshahoma.png"),
                    Image.asset("assets/png/ganeshahoma.png"),
                    Image.asset("assets/png/ganeshahoma.png"),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: 8.w,
                    height: 8.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentPage == index
                          ? Colors.orange
                          : Colors.grey.shade400,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text.rich(
                    TextSpan(
                      text: "Ganapathi Puja ",
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: GestureDetector(
                      onTap: () {
                        debugPrint("Share button tapped");
                      },
                      child: CustomSvgIcons(
                        height: 24.h,
                        width: 24.w,
                        icon: SvgIcons.shareIcon1,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // 🪔 Description with show more
              Text(
                showFullDescription
                    ? "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam..."
                    : "The Meenakshi Temple complex is literally a city – one of the largest of its kind in India and undoubtedly one of the oldest too.",
                style: const TextStyle(fontSize: 12, color: Colors.black87),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      showFullDescription = !showFullDescription;
                    });
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    showFullDescription ? "Show less" : "Show more",
                    style: const TextStyle(
                      color: Color(0xFF8C5E26),
                      fontSize: 16,
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFF8C5E26),
                      decorationThickness: 2.0,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // 🪔 Puja Date Section - CHANGED: Now has two date pickers
              const Text(
                "Puja Date",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),

              // CHANGED: Start Date Picker
              Row(
                children: [
                  Expanded(
                    child: ValueListenableBuilder(
                      valueListenable: startDate,
                      builder: (context, val, _) {
                        return GestureDetector(
                          onTap: () => _pickDate(context, true),
                          child: Container(
                            height: 52,
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFB0B0B0),
                                width: 1.0,
                              ),
                            ),
                            padding: const EdgeInsets.all(16.0),
                            child: Center(
                              child: Text(
                                startDate.value,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.bold,
                                    color: startDate.value != 'DD/MM/YYYY'
                                        ? Colors.black
                                        : const Color(0xFF4C4C4C),
                                    fontFamily: "CabinetGrotesk"),
                              ),
                              // const Icon(
                              //   Icons.calendar_today,
                              //   size: 24.0,
                              //   color: Colors.grey,
                              // ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      "to",
                      style: TextStyle(
                        fontSize: 16.0,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                  // CHANGED: End Date Picker
                  Expanded(
                    child: ValueListenableBuilder(
                      valueListenable: endDate,
                      builder: (context, val, _) {
                        return GestureDetector(
                          onTap: () => _pickDate(context, false),
                          child: Container(
                            height: 52,
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFB0B0B0),
                                width: 1.0,
                              ),
                            ),
                            padding: const EdgeInsets.all(16.0),
                            child: Center(
                              child: Text(
                                endDate.value,
                                style: TextStyle(
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.bold,
                                    color: endDate.value != 'DD/MM/YYYY'
                                        ? Colors.black
                                        : const Color(0xFF4C4C4C),
                                    fontFamily: "CabinetGrotesk"),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),

              // CHANGED: Added the descriptive text from new UI
              const SizedBox(height: 12),
              const Text(
                "After booking, a WhatsApp community link will be shared-join to get complete puja updates.",
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.black87,
                  // fontStyle: FontStyle.italic,
                ),
              ),

              const SizedBox(height: 17),

              // 🪔 Puja Shulk (unchanged)
              const Text(
                "Puja Shulk",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),

              ValueListenableBuilder<int?>(
                valueListenable: selectedShulk,
                builder: (context, val, _) {
                  return Row(
                    children: [
                      // First Option - ₹ 999 Per Person
                      Expanded(
                        child: GestureDetector(
                          onTap: () => selectedShulk.value = 999,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color.fromRGBO(255, 255, 255, 0.54),
                                  Color.fromRGBO(255, 255, 255, 0.09),
                                ],
                                stops: [-0.0355, 1.0461],
                                transform:
                                    GradientRotation(152.57 * 3.14159 / 180),
                              ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: val == 999
                                    ? const Color(0xffAE6F29)
                                    : const Color(0xFFB0B0B0),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "₹ 999",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Container(
                                      width: 16,
                                      height: 16,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: val == 999
                                              ? const Color(0xffAE6F29)
                                              : Colors.grey,
                                          width: 2,
                                        ),
                                        color: val == 999
                                            ? const Color(0xffAE6F29)
                                            : Colors.transparent,
                                      ),
                                      child: val == 999
                                          ? const Icon(
                                              Icons.circle,
                                              size: 10,
                                              color: Colors.white,
                                            )
                                          : null,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  "Per Person",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Second Option - ₹ 1999 for 4 Family Members
                      Expanded(
                        child: GestureDetector(
                          onTap: () => selectedShulk.value = 1999,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color.fromRGBO(255, 255, 255, 0.54),
                                  Color.fromRGBO(255, 255, 255, 0.09),
                                ],
                                stops: [-0.0355, 1.0461],
                                transform:
                                    GradientRotation(152.57 * 3.14159 / 180),
                              ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: val == 1999
                                    ? const Color(0xffAE6F29)
                                    : const Color(0xFFB0B0B0),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "₹ 1999",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Container(
                                      width: 16,
                                      height: 16,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: val == 1999
                                              ? const Color(0xffAE6F29)
                                              : Colors.grey,
                                          width: 2,
                                        ),
                                        color: val == 1999
                                            ? const Color(0xffAE6F29)
                                            : Colors.transparent,
                                      ),
                                      child: val == 1999
                                          ? const Icon(
                                              Icons.circle,
                                              size: 10,
                                              color: Colors.white,
                                            )
                                          : null,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  "4 Family members",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 34),

              // 🪔 Book Button - CHANGED: Updated validation logic
              ValueListenableBuilder3<String, String, int?>(
                first: startDate,
                second: endDate,
                third: selectedShulk,
                builder: (context, start, end, shulk, _) {
                  final isEnabled = start != "DD/MM/YYYY" &&
                      end != "DD/MM/YYYY" &&
                      shulk != null;

                  return CommonElevatedButton(
                    isDisable: !isEnabled,
                    onPressed: isEnabled
                        ? () {
                            debugPrint(
                                "Booked for Start: $start, End: $end, Shulk: $shulk");
                          }
                        : null,
                    label: "Book",
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Helper class to listen to 2 ValueNotifiers at once
class ValueListenableBuilder2<A, B> extends StatelessWidget {
  final ValueListenable<A> first;
  final ValueListenable<B> second;
  final Widget Function(BuildContext, A, B, Widget?) builder;

  const ValueListenableBuilder2({
    super.key,
    required this.first,
    required this.second,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<A>(
      valueListenable: first,
      builder: (context, a, _) {
        return ValueListenableBuilder<B>(
          valueListenable: second,
          builder: (context, b, child) => builder(context, a, b, child),
        );
      },
    );
  }
}

/// NEW: Helper class to listen to 3 ValueNotifiers at once
class ValueListenableBuilder3<A, B, C> extends StatelessWidget {
  final ValueListenable<A> first;
  final ValueListenable<B> second;
  final ValueListenable<C> third;
  final Widget Function(BuildContext, A, B, C, Widget?) builder;

  const ValueListenableBuilder3({
    super.key,
    required this.first,
    required this.second,
    required this.third,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<A>(
      valueListenable: first,
      builder: (context, a, _) {
        return ValueListenableBuilder<B>(
          valueListenable: second,
          builder: (context, b, __) {
            return ValueListenableBuilder<C>(
              valueListenable: third,
              builder: (context, c, child) => builder(context, a, b, c, child),
            );
          },
        );
      },
    );
  }
}
