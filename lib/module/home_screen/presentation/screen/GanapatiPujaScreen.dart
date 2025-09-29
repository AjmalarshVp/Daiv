import 'dart:async';

import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/home_screen/data/home_puja_details_model.dart';
import 'package:daiv/module/store/address/domain/address_repo_impl.dart';
import 'package:daiv/module/store/address/presentation/bloc/address_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/cash_free_pg/cash_free_pg_service.dart';
import '../../../../utils/common_widgets/custom_snack_bar.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/common_widgets/login_prompt_dialog.dart';
import '../../../pujari/presentation/widgets/custom_success_dialog_widget.dart';
import '../../../store/address/data/model/address_model.dart';
import '../../domain/home_repository.dart';
import '../args/puja_details_args.dart';
import '../bloc/home_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class GanapatiPujaScreen extends StatefulWidget {
  final PujaDetailsArgs args;

  const GanapatiPujaScreen({super.key, required this.args});

  @override
  State<GanapatiPujaScreen> createState() => _GanapatiPujaScreenState();
}

class _GanapatiPujaScreenState extends State<GanapatiPujaScreen> {
  final ValueNotifier<int?> selectedShulk = ValueNotifier<int?>(null);
  late PageController _pageController;
  int _currentPage = 0;
  late HomeBloc _homeBloc;
  bool isLoading = true;
  HomePujaDetailsModel data = HomePujaDetailsModel();
  late Timer _autoScrollTimer;
  final int _autoScrollDuration = 3;
  bool showFullDescription = false;
  late AddressBloc _addressBloc;

  @override
  void initState() {
    super.initState();
    _homeBloc = HomeBloc(HomeRepository())
      ..add(GetPujaDetailsById(id: widget.args.id));
    _addressBloc = AddressBloc(addressRepo: AddressRepoImpl())
      ..add(GetAllAddress());
    _pageController = PageController();
    _startAutoScroll();
  }

  @override
  void dispose() {
    _autoScrollTimer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(
      Duration(seconds: _autoScrollDuration),
      (timer) {
        if (_pageController.hasClients &&
            data.posterImage != null &&
            data.posterImage!.isNotEmpty) {
          int nextPage = _currentPage + 1;
          if (nextPage >= data.posterImage!.length) {
            nextPage = 0;
          }

          _pageController.animateToPage(
            nextPage,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        }
      },
    );
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });

    _autoScrollTimer.cancel();
    _startAutoScroll();
  }

  String _getShortDescription(String fullDescription) {
    if (fullDescription.isEmpty) return "";
    if (fullDescription.length <= 150) return fullDescription;
    return '${fullDescription.substring(0, 150)}...';
  }

  String _formatDate(dynamic dateValue) {
    if (dateValue == null) return "DD/MM/YYYY";

    try {
      // Handle if it's already a DateTime object
      if (dateValue is DateTime) {
        return "${dateValue.day.toString().padLeft(2, '0')}/${dateValue.month.toString().padLeft(2, '0')}/${dateValue.year}";
      }

      // Handle if it's a String
      if (dateValue is String) {
        if (dateValue.isEmpty) return "DD/MM/YYYY";
        DateTime date = DateTime.parse(dateValue);
        return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}";
      }

      // If it's some other type, try to convert to string
      return dateValue.toString();
    } catch (e) {
      // If parsing fails, return the placeholder
      return "DD/MM/YYYY";
    }
  }

  // ========== ADDED: Safe date check method ==========
  bool _hasDate(dynamic dateValue) {
    if (dateValue == null) return false;
    if (dateValue is String && dateValue.isEmpty) return false;
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => _homeBloc,
        ),
        BlocProvider(
          create: (context) => _addressBloc,
        ),
      ],
      child: CustomScaffold(
        appBar: CustomAppBar(
          title: widget.args.title ?? "",
          action: [
            CustomSvgIcons(icon: SvgIcons.searchIcon),
            10.wGap,
            CustomSvgIcons(icon: SvgIcons.heart),
            10.wGap,
            CustomSvgIcons(icon: SvgIcons.cart_icon),
            15.wGap,
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: BlocListener<HomeBloc, HomeState>(
              listener: (context, state) {
                if (state is GetHomePujaDetails) {
                  setState(() {
                    isLoading = false;
                    data = state.data;
                  });

                  if (_autoScrollTimer.isActive) {
                    _autoScrollTimer.cancel();
                  }
                  _startAutoScroll();
                }
                if (state is PaymentVerificationHomePujaState) {
                  if (state.data.orderStatus == 'PAID') {
                    bookPujaPaymentSucess(
                        context, state.data.orderAmount ?? "");
                  } else {
                    if (mounted) {
                      showDialog(
                        context: context,
                        builder: (context) {
                          Future.delayed(const Duration(seconds: 3), () {
                            if (context.canPop()) context.pop();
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
                }
                if (state is HomeBookingPujaSuccessState) {
                  CashFreePaymentService service = CashFreePaymentService();
                  service.startPayment(
                    orderId: state.data.orderId ?? '',
                    sessionId: state.data.sessionId ?? '',
                    onSuccess: (String text) {
                      _homeBloc.add(VerifyPaymentHomePujaEvent(
                          id: state.data.orderId ?? ''));
                    },
                    onError: (_, text) {
                      CustomSnackBar(
                        message: "Payment Cancelled",
                        context: context,
                      ).showError();
                    },
                  );
                }
              },
              child: BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {
                  if (isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Image Carousel with Auto-scroll
                      SizedBox(
                        height: 220,
                        child: PageView(
                          controller: _pageController,
                          onPageChanged: _onPageChanged,
                          // Fixed: using the method
                          children: data.posterImage!.map<Widget>((e) {
                            return Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  e,
                                  fit: BoxFit.cover,
                                  loadingBuilder:
                                      (context, child, loadingProgress) {
                                    if (loadingProgress == null) return child;
                                    return const Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  },
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(Icons.broken_image, size: 50),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Dynamic Scroll Indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:
                            List.generate(data.posterImage!.length, (index) {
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

                      // Title and Share Button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            data.pujaTitle ?? "",
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: GestureDetector(
                              onTap: () => debugPrint("Share button tapped"),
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

                      // Description with Show More/Less
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            showFullDescription
                                ? data.pujaDescription ?? ""
                                : _getShortDescription(
                                    data.pujaDescription ?? ""),
                            style: const TextStyle(
                                fontSize: 12, color: Colors.black87),
                          ),
                          if (showFullDescription &&
                              data.pujaAdditionalInfo != null) ...[
                            const SizedBox(height: 16),
                            const Text(
                              "Additional Details",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              data.pujaAdditionalInfo!,
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.black87),
                            ),
                          ],
                          if (data.pujaDescription != null &&
                              data.pujaDescription!.length > 150)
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
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                    decorationColor: Color(0xFF8C5E26),
                                    decorationThickness: 2.0,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Puja Date Section
                      const Text(
                        "Puja Date",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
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
                                  // ========== UPDATED: Use the format method directly ==========
                                  _formatDate(data.startDate),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.bold,
                                    // ========== UPDATED: Use the safe check method ==========
                                    color: _hasDate(data.startDate)
                                        ? Colors.black
                                        : const Color(0xFF4C4C4C),
                                    fontFamily: "CabinetGrotesk",
                                  ),
                                ),
                              ),
                            ),
                          ),
                          if (!(data.sameDate ?? true)) ...[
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
                                    // ========== UPDATED: Use the format method directly ==========
                                    _formatDate(data.endDate),
                                    style: TextStyle(
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.bold,
                                      // ========== UPDATED: Use the safe check method ==========
                                      color: _hasDate(data.endDate)
                                          ? Colors.black
                                          : const Color(0xFF4C4C4C),
                                      fontFamily: "CabinetGrotesk",
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      10.hGap,
                      // BlocBuilder<AddressBloc, AddressState>(
                      //   builder: (context, state) {
                      //     if (state is ShippingAddressState) {
                      //       Address? defaultAddress;
                      //
                      //       if (state.addresses?.addresses?.isNotEmpty ?? false) {
                      //         defaultAddress = state.addresses!.addresses!.firstWhere(
                      //               (e) => e.isDefault,
                      //           orElse: () => state.addresses!.addresses!.first, // always returns Address
                      //         );
                      //       } else {
                      //         defaultAddress = null; // no addresses
                      //       }
                      //
                      //
                      //       if (defaultAddress == null) {
                      //         return const SizedBox(); // No default address
                      //       }
                      //
                      //       final data = defaultAddress;
                      //
                      //       return Column(
                      //         children: [
                      //           GestureDetector(
                      //             onTap: () {
                      //               // handle tap on default address
                      //             },
                      //             child: Container(
                      //               decoration: BoxDecoration(
                      //                 color: Colors.transparent,
                      //                 borderRadius: BorderRadius.circular(12),
                      //               ),
                      //               // width: MediaQuery.of(context).size.width - 40,
                      //               padding: const EdgeInsets.all(0),
                      //               child: Column(
                      //                 crossAxisAlignment:
                      //                     CrossAxisAlignment.start,
                      //                 children: [
                      //                   Row(
                      //                     children: [
                      //                       TextWidget(
                      //                         textContent: data.name,
                      //                         tStyle: style.bold14!,
                      //                       ),
                      //                       7.wGap,
                      //                       const Spacer(),
                      //                       GestureDetector(
                      //                         onTap: () => context
                      //                             .push(
                      //                               Routes
                      //                                   .ecommAddressLandingScreen,
                      //                               extra: data,
                      //                             )
                      //                             .then((val) => _addressBloc
                      //                                 .add(GetAllAddress())),
                      //
                      //                         // context
                      //                         //     .push(
                      //                         //       Routes.addAddressScreen,
                      //                         //       extra: data,
                      //                         //     )
                      //                         //     .then((val) => _addressBloc
                      //                         //         .add(GetAllAddress())),
                      //                         child: CustomSvgIcons(
                      //                             icon: SvgIcons.editIcon),
                      //                       ),
                      //                     ],
                      //                   ),
                      //                   5.hGap,
                      //                   TextWidget(
                      //                     textContent:
                      //                         '${data.addressLine1}, ${data.addressLine2} ${data.pinCode}',
                      //                     tStyle: style.medium14Black!
                      //                         .copyWith(color: Colors.black),
                      //                     tAlign: TextAlign.left,
                      //                     overFlow: TextOverflow.ellipsis,
                      //                   ),
                      //                   5.hGap,
                      //                   TextWidget(
                      //                     textContent: data.addressLine2,
                      //                     tStyle: style.medium14!,
                      //                   ),
                      //                   // Align(
                      //                   //   alignment: Alignment.centerRight,
                      //                   //   child: GestureDetector(
                      //                   //     onTap: () {
                      //                   //       // _bloc.add(DeleteAddress(id: data.addressId.toString()));
                      //                   //     },
                      //                   //     child: CustomSvgIcons(
                      //                   //         icon: SvgIcons.deleteIcon),
                      //                   //   ),
                      //                   // ),
                      //                 ],
                      //               ),
                      //             ),
                      //           ),
                      //         ],
                      //       );
                      //     } else {
                      //       return const CircularProgressIndicator();
                      //     }
                      //   },
                      // ),

                      // BlocBuilder<AddressBloc, AddressState>(
                      //   builder: (context, state) {
                      //     if (state is ShippingAddressState) {
                      //       return SizedBox(
                      //         height: 100.h,
                      //         child: ListView.separated(
                      //           itemCount: state.addresses.addresses.length,
                      //           itemBuilder: (context, index) {
                      //             final data = state.addresses.addresses[index];
                      //             if (data.isDefault) {
                      //               return GestureDetector(
                      //                 onTap: () {
                      //                   // _isSwitched.value = index;
                      //                 },
                      //                 child: Row(
                      //                   crossAxisAlignment:
                      //                       CrossAxisAlignment.start,
                      //                   children: [
                      //                     Container(
                      //                       decoration: BoxDecoration(
                      //                           color: Colors.transparent,
                      //                           borderRadius:
                      //                               BorderRadius.circular(12)),
                      //                       width: MediaQuery.of(context)
                      //                               .size
                      //                               .width -
                      //                           40,
                      //                       child: Padding(
                      //                         padding:
                      //                             const EdgeInsets.all(8.0),
                      //                         child: Column(
                      //                           mainAxisAlignment:
                      //                               MainAxisAlignment.start,
                      //                           crossAxisAlignment:
                      //                               CrossAxisAlignment.start,
                      //                           children: [
                      //                             Row(
                      //                               children: [
                      //                                 TextWidget(
                      //                                   textContent: data.name,
                      //                                   tStyle: style.bold14!,
                      //                                 ),
                      //                                 7.wGap,
                      //                                 // Visibility(
                      //                                 //   visible: data.isDefault,
                      //                                 //   child: Container(
                      //                                 //     padding:
                      //                                 //         const EdgeInsets.all(5),
                      //                                 //     decoration: BoxDecoration(
                      //                                 //       color: const Color(
                      //                                 //           0xFFE4E4E4),
                      //                                 //       borderRadius:
                      //                                 //           BorderRadius.circular(
                      //                                 //               8),
                      //                                 //     ),
                      //                                 //     child: TextWidget(
                      //                                 //       textContent:
                      //                                 //           appLocalization
                      //                                 //               .byDefault,
                      //                                 //       tStyle: style.regular14!,
                      //                                 //     ),
                      //                                 //   ),
                      //                                 // ),
                      //                                 const Spacer(),
                      //                                 Align(
                      //                                   alignment: Alignment
                      //                                       .centerRight,
                      //                                   child: GestureDetector(
                      //                                     onTap: () => context
                      //                                         .push(
                      //                                           Routes
                      //                                               .addAddressScreen,
                      //                                           extra: state
                      //                                                   .addresses
                      //                                                   .addresses[
                      //                                               index],
                      //                                         )
                      //                                         .then((val) =>
                      //                                             _addressBloc.add(
                      //                                                 GetAllAddress())),
                      //                                     child: CustomSvgIcons(
                      //                                       icon: SvgIcons
                      //                                           .editIcon,
                      //                                     ),
                      //                                   ),
                      //                                 ),
                      //                                 // if (data.isDefault)
                      //                                 //   TextWidget(
                      //                                 //     textContent: "Default",
                      //                                 //     tStyle: style
                      //                                 //         .semiBold12GrayPrimary!
                      //                                 //         .copyWith(
                      //                                 //             color:
                      //                                 //                 Colors.red),
                      //                                 //   ),
                      //                               ],
                      //                             ),
                      //                             5.hGap,
                      //                             SizedBox(
                      //                               width:
                      //                                   MediaQuery.of(context)
                      //                                           .size
                      //                                           .width -
                      //                                       40,
                      //                               child: TextWidget(
                      //                                 textContent:
                      //                                     '${data.addressLine1}, ${data.addressLine2} ${data.pinCode}',
                      //                                 tStyle: style
                      //                                     .medium14Black!
                      //                                     .copyWith(
                      //                                   color: Colors.black,
                      //                                 ),
                      //                                 tAlign: TextAlign.left,
                      //                                 overFlow:
                      //                                     TextOverflow.ellipsis,
                      //                               ),
                      //                             ),
                      //                             5.hGap,
                      //                             TextWidget(
                      //                               textContent:
                      //                                   data.addressLine2,
                      //                               tStyle: style.medium14!,
                      //                             ),
                      //                             Align(
                      //                               alignment:
                      //                                   Alignment.centerRight,
                      //                               child: GestureDetector(
                      //                                 onTap: () {
                      //                                   // _bloc.add(DeleteAddress(
                      //                                   //     id: data.addressId
                      //                                   //         .toString()));
                      //                                 },
                      //                                 child: CustomSvgIcons(
                      //                                   icon:
                      //                                       SvgIcons.deleteIcon,
                      //                                 ),
                      //                               ),
                      //                             ),
                      //                           ],
                      //                         ),
                      //                       ),
                      //                     )
                      //                   ],
                      //                 ),
                      //               );
                      //             }
                      //           },
                      //           separatorBuilder:
                      //               (BuildContext context, int index) {
                      //             return 20.hGap;
                      //           },
                      //         ),
                      //       );
                      //     } else {
                      //       return const CircularProgressIndicator();
                      //     }
                      //   },
                      // ),

                      const SizedBox(height: 12),
                      const Text(
                        "After booking, a WhatsApp community link will be shared-join to get complete puja updates.",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 17),

                      // Puja Shulk Section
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
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => selectedShulk.value = 1,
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
                                        transform: GradientRotation(
                                            152.57 * 3.14159 / 180),
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: val == 1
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
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "₹ ${data.individualPrice ?? 0}",
                                              style: const TextStyle(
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
                                                  color: val == 1
                                                      ? const Color(0xffAE6F29)
                                                      : Colors.grey,
                                                  width: 2,
                                                ),
                                                color: val == 1
                                                    ? const Color(0xffAE6F29)
                                                    : Colors.transparent,
                                              ),
                                              child: val == 1
                                                  ? const Icon(Icons.circle,
                                                      size: 10,
                                                      color: Colors.white)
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
                                  onTap: () => selectedShulk.value = 2,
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
                                        transform: GradientRotation(
                                            152.57 * 3.14159 / 180),
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: val == 2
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
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "₹ ${data.familyPrice ?? 0}",
                                              style: const TextStyle(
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
                                                  color: val == 2
                                                      ? const Color(0xffAE6F29)
                                                      : Colors.grey,
                                                  width: 2,
                                                ),
                                                color: val == 2
                                                    ? const Color(0xffAE6F29)
                                                    : Colors.transparent,
                                              ),
                                              child: val == 2
                                                  ? const Icon(Icons.circle,
                                                      size: 10,
                                                      color: Colors.white)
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
                      const SizedBox(height: 134),

                      // Book Button
                    ],
                  );
                },
              ),
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: ValueListenableBuilder<int?>(
          valueListenable: selectedShulk,
          builder: (context, shulk, _) {
            final isEnabled = shulk != null;

            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: CommonElevatedButton(
                isDisable: !isEnabled,
                onPressed: isEnabled
                    ? () {
                        _homeBloc.add(BookPoojaEvent(
                          pujaType: shulk == 1 ? "INDIVIDUAL" : "FAMILY",
                          pujaId: widget.args.id,
                        ));
                      }
                    : null,
                label: "Book",
              ),
            );
          },
        ),
      ),
    );
  }
}
