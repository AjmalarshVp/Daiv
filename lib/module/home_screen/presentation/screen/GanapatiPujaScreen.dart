import 'package:daiv/module/home_screen/data/home_puja_details_model.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/cash_free_pg/cash_free_pg_service.dart';
import '../../../../utils/common_widgets/custom_snack_bar.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../pujari/presentation/widgets/custom_success_dialog_widget.dart';
import '../../domain/home_repository.dart';
import '../args/puja_details_args.dart';
import '../bloc/home_bloc.dart';

class GanapatiPujaScreen extends StatefulWidget {
  final PujaDetailsArgs args;

  const GanapatiPujaScreen({super.key, required this.args});

  @override
  State<GanapatiPujaScreen> createState() => _GanapatiPujaScreenState();
}

class _GanapatiPujaScreenState extends State<GanapatiPujaScreen> {
  // CHANGED: Simple variables instead of ValueNotifiers since no user interaction
  String startDate = 'DD/MM/YYYY'; // Will be set from API
  String endDate = 'DD/MM/YYYY'; // Will be set from API
  final ValueNotifier<int?> selectedShulk = ValueNotifier<int?>(null);
  late PageController _pageController;
  int _currentPage = 0;
  late HomeBloc _homeBloc;
  bool isLoading = true;
  HomePujaDetailsModel data = HomePujaDetailsModel();

  @override
  void initState() {
    super.initState();
    _homeBloc = HomeBloc(HomeRepository())
      ..add(GetPujaDetailsById(id: widget.args.id));
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  bool showFullDescription = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _homeBloc,
      child: CustomScaffold(
        appBar: CustomAppBar(
          title: widget.args.title ?? "",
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
            child: BlocListener<HomeBloc, HomeState>(
              listener: (context, state) {
                if (state is GetHomePujaDetails) {
                  isLoading = false;
                  data = state.data;
                }
                if (state is PaymentVerificationHomePujaState) {
                  if (mounted) {
                    showDialog(
                      context: context,
                      builder: (context) {
                        Future.delayed(const Duration(seconds: 3), () {
                          if (context.canPop()) {
                            context.pop();
                          }
                        });

                        return CustomSuccessDialog(
                          amount: state.data.orderAmount ?? '',
                          isSuccess: state.data.orderStatus == 'PAID',
                        );
                      },
                    ).then((val) {
                      if (state.data.orderStatus == 'PAID') {
                        context.pop();
                      }
                    });
                  }
                }
                if (state is HomeBookingPujaSuccessState) {
                  CashFreePaymentService service = CashFreePaymentService();
                  service.startPayment(
                      orderId: state.data.orderId ?? '',
                      sessionId: state.data.sessionId ?? '',
                      onSuccess: (String text) {
                        print(
                            'object------------------------------------------------------02');

                        _homeBloc.add(VerifyPaymentHomePujaEvent(
                            id: state.data.orderId ?? ''));
                      },
                      onError: (_, text) {
                        print(
                            'object------------------------------------------------------09');
                        CustomSnackBar(
                                message: "Payment Cancelled", context: context)
                            .showError();
                      });
                }
              },
              child: BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {
                  return isLoading
                      ? const CircularProgressIndicator()
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 220,
                              child: PageView(
                                controller: _pageController,
                                onPageChanged: (index) {
                                  setState(() {
                                    _currentPage = index;
                                  });
                                },
                                children: data.posterImage!.map<Widget>((e) {
                                  return Image.network(
                                    e, // your image URL
                                    fit: BoxFit.cover,
                                    loadingBuilder:
                                        (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return const Center(
                                        child: CircularProgressIndicator(),
                                      );
                                    },
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            const Icon(Icons.broken_image,
                                                size: 50),
                                  );
                                }).toList(),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(5, (index) {
                                return Container(
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 4),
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
                                Text.rich(
                                  TextSpan(
                                    text: data.pujaTitle,
                                    style: const TextStyle(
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

                            Text(
                              showFullDescription
                                  ? data.pujaDescription ?? ""
                                  : data.pujaAdditionalInfo ?? "",
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.black87),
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
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  showFullDescription
                                      ? "Show less"
                                      : "Show more",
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

                            const Text(
                              "Puja Date",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                // Start Date Box (Static)
                                Expanded(
                                  child: Container(
                                    height: 52,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: const Color(0xFFB0B0B0),
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        data.startDate.toString() ?? "",
                                        // Will be set from API
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.bold,
                                            color: startDate != 'DD/MM/YYYY'
                                                ? Colors.black
                                                : const Color(0xFF4C4C4C),
                                            fontFamily: "CabinetGrotesk"),
                                      ),
                                    ),
                                  ),
                                ),

                                if (!data.sameDate!)
                                  const Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 8.0),
                                    child: Text(
                                      "to",
                                      style: TextStyle(
                                        fontSize: 16.0,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),

                                if (!data.sameDate!)
                                  Expanded(
                                    child: Container(
                                      height: 52,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: const Color(0xFFB0B0B0),
                                          width: 1.0,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          data.endDate.toString(),
                                          style: TextStyle(
                                              fontSize: 16.0,
                                              fontWeight: FontWeight.bold,
                                              color: endDate != 'DD/MM/YYYY'
                                                  ? Colors.black
                                                  : const Color(0xFF4C4C4C),
                                              fontFamily: "CabinetGrotesk"),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),

                            // Descriptive text
                            const SizedBox(height: 12),
                            const Text(
                              "After booking, a WhatsApp community link will be shared-join to get complete puja updates.",
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.black87,
                              ),
                            ),

                            const SizedBox(height: 17),

                            // 🪔 Puja Shulk (unchanged)
                            const Text(
                              "Puja Shulk",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w600),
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
                                                Color.fromRGBO(
                                                    255, 255, 255, 0.54),
                                                Color.fromRGBO(
                                                    255, 255, 255, 0.09),
                                              ],
                                              stops: [-0.0355, 1.0461],
                                              transform: GradientRotation(
                                                  152.57 * 3.14159 / 180),
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            border: Border.all(
                                              color: val == 999
                                                  ? const Color(0xffAE6F29)
                                                  : const Color(0xFFB0B0B0),
                                              width: 1,
                                            ),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "₹ ${data.individualPrice ?? 0}",
                                                    style: const TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.bold,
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
                                                            ? const Color(
                                                                0xffAE6F29)
                                                            : Colors.grey,
                                                        width: 2,
                                                      ),
                                                      color: val == 999
                                                          ? const Color(
                                                              0xffAE6F29)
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
                                                Color.fromRGBO(
                                                    255, 255, 255, 0.54),
                                                Color.fromRGBO(
                                                    255, 255, 255, 0.09),
                                              ],
                                              stops: [-0.0355, 1.0461],
                                              transform: GradientRotation(
                                                  152.57 * 3.14159 / 180),
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            border: Border.all(
                                              color: val == 1999
                                                  ? const Color(0xffAE6F29)
                                                  : const Color(0xFFB0B0B0),
                                              width: 1,
                                            ),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "₹ ${data.familyPrice ?? 0}",
                                                    style: const TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.bold,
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
                                                            ? const Color(
                                                                0xffAE6F29)
                                                            : Colors.grey,
                                                        width: 2,
                                                      ),
                                                      color: val == 1999
                                                          ? const Color(
                                                              0xffAE6F29)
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
                                              Text(
                                                "${data.familyMemberCount} Family members",
                                                style: const TextStyle(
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

                            ValueListenableBuilder<int?>(
                              valueListenable: selectedShulk,
                              builder: (context, shulk, _) {
                                // CHANGED: Only check shulk selection since dates come from API
                                final isEnabled = shulk != null;

                                return CommonElevatedButton(
                                  isDisable: !isEnabled,
                                  onPressed: isEnabled
                                      ? () {
                                          _homeBloc.add(BookPoojaEvent(
                                              pujaType: "FAMILY", pujaId: 7));
                                          debugPrint(
                                              "Booked for Dates: $startDate to $endDate, Shulk: $shulk");
                                        }
                                      : null,
                                  label: "Book",
                                );
                              },
                            ),
                          ],
                        );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
