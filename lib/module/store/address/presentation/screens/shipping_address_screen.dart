// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/module/store/address/data/model/address_model.dart';
// import 'package:daiv/module/store/address/domain/address_repo_impl.dart';
// import 'package:daiv/module/store/address/presentation/bloc/address_bloc.dart';
// import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
// import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
// import 'package:daiv/utils/constants/routes_name.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:go_router/go_router.dart';
//
// import '../widgets/circular_select_button.dart';
//
// class ShippingAddressScreen extends StatefulWidget {
//   const ShippingAddressScreen({super.key});
//
//   @override
//   State<ShippingAddressScreen> createState() => _ShippingAddressScreenState();
// }
//
// class _ShippingAddressScreenState extends State<ShippingAddressScreen> {
//   final ValueNotifier<int> _isSwitched = ValueNotifier<int>(0);
//
//   late AddressBloc _bloc;
//
//   @override
//   void initState() {
//     _bloc = AddressBloc(addressRepo: AddressRepoImpl())..add(GetAllAddress());
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     final appLocalization = AppLocalizations.of(context)!;
//
//     return PopScope(
//       canPop: false,
//       onPopInvoked: (v) {
//         context.pop(true);
//       },
//       child: CustomScaffold(
//         appBar: CustomAppBar(
//           title: appLocalization.addresses,
//           leadingWidget: BackButton(
//             onPressed: () {
//               context.pop(true);
//             },
//           ),
//         ),
//         body: SafeArea(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 10.w),
//             child: Column(
//               children: [
//                 30.hGap,
//                 GestureDetector(
//                   onTap: () {
//                     context
//                         .push(
//                           Routes.addAddressScreen,
//                         )
//                         .then((v) => _bloc.add(GetAllAddress()));
//                   },
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 12.w),
//                     child: Container(
//                       height: 60.h,
//                       decoration: BoxDecoration(
//                         color: const Color(0xFFFFFFFF),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.3),
//                             blurRadius: 8,
//                             offset: const Offset(2, 2),
//                           ),
//                         ],
//                         borderRadius: BorderRadius.circular(8),
//                         gradient: const LinearGradient(
//                           colors: [
//                             Color(0xffAE6F29),
//                             Color(0xffF2CF66),
//                             Color(0xffFFD55D),
//                             Color(0xffCD9738),
//                           ],
//                         ),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 16, vertical: 14),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Padding(
//                               padding: EdgeInsets.only(top: 0.w),
//                               child: SvgPicture.asset(
//                                 SvgIcons.plus2,
//                                 height: 13,
//                                 width: 13,
//                                 color: Colors.black,
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             Text(
//                               'Add Address',
//                               style: style.bold14,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 22.hGap,
//                 BlocProvider(
//                   create: (context) => _bloc,
//                   child: BlocListener<AddressBloc, AddressState>(
//                     listener: (context, state) {
//                       if (state is AddressDeletedState) {
//                         _bloc.add(GetAllAddress());
//                       }
//                       if (state is AddressUpdatedState) {
//                         _bloc.add(GetAllAddress());
//                       }
//                     },
//                     child: BlocBuilder<AddressBloc, AddressState>(
//                       builder: (context, state) {
//                         if (state is ShippingAddressState) {
//                           final addresses = state.addresses.addresses;
//                           final defaultIndex =
//                               addresses.indexWhere((e) => e.isDefault);
//                           _isSwitched.value =
//                               defaultIndex != -1 ? defaultIndex : 0;
//                           return SizedBox(
//                             height: 605.h,
//                             child: ListView.separated(
//                               itemCount: state.addresses.addresses.length,
//                               itemBuilder: (context, index) {
//                                 final data = state.addresses.addresses[index];
//                                 // if (data.isDefault) {
//                                 //   _isSwitched.value = index;
//                                 // }
//                                 return GestureDetector(
//                                   onTap: () {
//                                     _isSwitched.value = index;
//                                     _bloc.add(
//                                       UpdateAddress(
//                                         id: data.addressId.toString(),
//                                         address: AddAddress(
//                                           name: data.name,
//                                           phoneNumber: data.phoneNumber,
//                                           addressLine1: data.addressLine1,
//                                           addressLine2: data.addressLine2,
//                                           city: data.city,
//                                           state: data.state,
//                                           country: 'India',
//                                           pinCode: data.pinCode,
//                                           isDefault: true,
//                                         ),
//                                       ),
//                                     );
//                                   },
//                                   child: Row(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       10.wGap,
//                                       Container(
//                                         decoration: BoxDecoration(
//                                             color: Colors.white,
//                                             borderRadius:
//                                                 BorderRadius.circular(12)),
//                                         width:
//                                             MediaQuery.of(context).size.width -
//                                                 40,
//                                         child: Padding(
//                                           padding: const EdgeInsets.all(8.0),
//                                           child: Column(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.start,
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               Row(
//                                                 children: [
//                                                   Padding(
//                                                     padding:
//                                                         EdgeInsets.symmetric(
//                                                             horizontal: 1.w,
//                                                             vertical: 10.h),
//                                                     child:
//                                                         ValueListenableBuilder(
//                                                             valueListenable:
//                                                                 _isSwitched,
//                                                             builder: (context,
//                                                                 val, child) {
//                                                               return CircularSelectButton(
//                                                                 isSelected:
//                                                                     val ==
//                                                                         index,
//                                                               );
//                                                             }),
//                                                   ),
//                                                   10.wGap,
//                                                   const Text(
//                                                     "Set as default",
//                                                     style: TextStyle(
//                                                         fontWeight:
//                                                             FontWeight.w600,
//                                                         color:
//                                                             Color(0xffCD9738)),
//                                                   )
//                                                 ],
//                                               ),
//                                               Row(
//                                                 children: [
//                                                   TextWidget(
//                                                     textContent: data.name,
//                                                     tStyle: style.bold14!,
//                                                   ),
//                                                   7.wGap,
//                                                   // Visibility(
//                                                   //   visible: data.isDefault,
//                                                   //   child: Container(
//                                                   //     padding:
//                                                   //         const EdgeInsets.all(5),
//                                                   //     decoration: BoxDecoration(
//                                                   //       color: const Color(
//                                                   //           0xFFE4E4E4),
//                                                   //       borderRadius:
//                                                   //           BorderRadius.circular(
//                                                   //               8),
//                                                   //     ),
//                                                   //     child: TextWidget(
//                                                   //       textContent:
//                                                   //           appLocalization
//                                                   //               .byDefault,
//                                                   //       tStyle: style.regular14!,
//                                                   //     ),
//                                                   //   ),
//                                                   // ),
//                                                   const Spacer(),
//                                                   Align(
//                                                     alignment:
//                                                         Alignment.centerRight,
//                                                     child: GestureDetector(
//                                                       onTap: () => context
//                                                           .push(
//                                                             Routes
//                                                                 .addAddressScreen,
//                                                             extra: state
//                                                                     .addresses
//                                                                     .addresses[
//                                                                 index],
//                                                           )
//                                                           .then((val) => _bloc.add(
//                                                               GetAllAddress())),
//                                                       child: CustomSvgIcons(
//                                                         icon: SvgIcons.editIcon,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                   // if (data.isDefault)
//                                                   //   TextWidget(
//                                                   //     textContent: "Default",
//                                                   //     tStyle: style
//                                                   //         .semiBold12GrayPrimary!
//                                                   //         .copyWith(
//                                                   //             color:
//                                                   //                 Colors.red),
//                                                   //   ),
//                                                 ],
//                                               ),
//                                               5.hGap,
//                                               SizedBox(
//                                                 width: MediaQuery.of(context)
//                                                         .size
//                                                         .width -
//                                                     40,
//                                                 child: TextWidget(
//                                                   textContent:
//                                                       '${data.addressLine1}, ${data.addressLine2} ${data.pinCode}',
//                                                   tStyle: style.medium14Black!
//                                                       .copyWith(
//                                                     color: Colors.black,
//                                                   ),
//                                                   tAlign: TextAlign.left,
//                                                   overFlow:
//                                                       TextOverflow.ellipsis,
//                                                 ),
//                                               ),
//                                               5.hGap,
//                                               TextWidget(
//                                                 textContent: data.addressLine2,
//                                                 tStyle: style.medium14!,
//                                               ),
//                                               Align(
//                                                 alignment:
//                                                     Alignment.centerRight,
//                                                 child: GestureDetector(
//                                                   onTap: () {
//                                                     _bloc.add(DeleteAddress(
//                                                         id: data.addressId
//                                                             .toString()));
//                                                   },
//                                                   child: CustomSvgIcons(
//                                                     icon: SvgIcons.deleteIcon,
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       )
//                                     ],
//                                   ),
//                                 );
//                               },
//                               separatorBuilder:
//                                   (BuildContext context, int index) {
//                                 return 20.hGap;
//                               },
//                             ),
//                           );
//                         } else {
//                           return const CircularProgressIndicator();
//                         }
//                       },
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ),
//         // bottomNavigationBar: Padding(
//         //   padding: const EdgeInsets.all(12.0),
//         //   child: CommonElevatedButton(
//         //     label: appLocalizations.shipToThisAddress,
//         //     width: MediaQuery.of(context).size.width,
//         //   ),
//         // ),
//       ),
//     );
//   }
// }

import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/address/data/model/address_model.dart';
import 'package:daiv/module/store/address/domain/address_repo_impl.dart';
import 'package:daiv/module/store/address/presentation/bloc/address_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../widgets/circular_select_button.dart';

class ShippingAddressScreen extends StatefulWidget {
  const ShippingAddressScreen({super.key});

  @override
  State<ShippingAddressScreen> createState() => _ShippingAddressScreenState();
}

class _ShippingAddressScreenState extends State<ShippingAddressScreen> {
  /// 🔥 Store default selected address using addressId
  final ValueNotifier<String?> _selectedAddressId = ValueNotifier(null);

  late AddressBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = AddressBloc(addressRepo: AddressRepoImpl())..add(GetAllAddress());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

    return PopScope(
      canPop: false,
      onPopInvoked: (v) {
        context.pop(true);
      },
      child: CustomScaffold(
        appBar: CustomAppBar(
          title: appLocalization.addresses,
          leadingWidget: BackButton(
            onPressed: () => context.pop(true),
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Column(
              children: [
                30.hGap,

                // ---------------- Add Address Button ----------------
                GestureDetector(
                  onTap: () async {
                    await context.push(Routes.addAddressScreen);
                    _bloc.add(GetAllAddress());
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Container(
                      height: 60.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(2, 2),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(8),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xffAE6F29),
                            Color(0xffF2CF66),
                            Color(0xffFFD55D),
                            Color(0xffCD9738),
                          ],
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              SvgIcons.plus2,
                              height: 13,
                              width: 13,
                              color: Colors.black,
                            ),
                            const SizedBox(width: 8),
                            Text('Add Address', style: style.bold14),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                22.hGap,

                // ---------------- Address List Bloc ----------------
                BlocProvider(
                  create: (context) => _bloc,
                  child: BlocListener<AddressBloc, AddressState>(
                    listener: (context, state) {
                      if (state is AddressDeletedState ||
                          state is AddressUpdatedState) {
                        _bloc.add(GetAllAddress());
                      }
                    },
                    child: BlocBuilder<AddressBloc, AddressState>(
                      builder: (context, state) {
                        if (state is ShippingAddressState) {
                          /// COPY the list to avoid mutating original
                          final addresses = [...state.addresses.addresses];

                          /// SORT — default address always first
                          addresses.sort((a, b) {
                            if (a.isDefault && !b.isDefault) return -1;
                            if (!a.isDefault && b.isDefault) return 1;
                            return 0;
                          });

                          /// Set selected default addressId ONCE when loaded
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            final defaultAddr = addresses.firstWhere(
                                (e) => e.isDefault,
                                orElse: () => addresses.first);

                            _selectedAddressId.value =
                                defaultAddr.addressId.toString();
                          });

                          return Expanded(
                            child: ListView.separated(
                              shrinkWrap: true,
                              itemCount: addresses.length,
                              separatorBuilder: (context, index) => 20.hGap,
                              itemBuilder: (context, index) {
                                final data = addresses[index];

                                return GestureDetector(
                                  onTap: () {
                                    /// Update selected address by ID
                                    _selectedAddressId.value =
                                        data.addressId.toString();

                                    /// Update backend default address
                                    _bloc.add(
                                      UpdateAddress(
                                        id: data.addressId.toString(),
                                        address: AddAddress(
                                          name: data.name,
                                          phoneNumber: data.phoneNumber,
                                          addressLine1: data.addressLine1,
                                          addressLine2: data.addressLine2,
                                          city: data.city,
                                          state: data.state,
                                          country: 'India',
                                          pinCode: data.pinCode,
                                          isDefault: true,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      10.wGap,
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        width:
                                            MediaQuery.of(context).size.width -
                                                40,
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 1.w,
                                                            vertical: 10.h),
                                                    child:
                                                        ValueListenableBuilder(
                                                      valueListenable:
                                                          _selectedAddressId,
                                                      builder: (context, val,
                                                          child) {
                                                        return CircularSelectButton(
                                                          isSelected: val ==
                                                              data.addressId
                                                                  .toString(),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                  10.wGap,
                                                  const Text(
                                                    "Set as default",
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Color(0xffCD9738),
                                                    ),
                                                  )
                                                ],
                                              ),

                                              /// Name + Edit
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  TextWidget(
                                                    textContent: data.name,
                                                    tStyle: style.bold14!,
                                                  ),
                                                  const Spacer(),
                                                  GestureDetector(
                                                    onTap: () async {
                                                      await context.push(
                                                        Routes.addAddressScreen,
                                                        extra: data,
                                                      );
                                                      _bloc
                                                          .add(GetAllAddress());
                                                    },
                                                    child: CustomSvgIcons(
                                                      icon: SvgIcons.editIcon,
                                                    ),
                                                  ),
                                                ],
                                              ),

                                              5.hGap,

                                              /// Address line
                                              SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width -
                                                    40,
                                                child: TextWidget(
                                                  textContent:
                                                      '${data.addressLine1}, ${data.addressLine2} ${data.pinCode}',
                                                  tAlign: TextAlign.start,
                                                  tStyle: style.medium14Black!
                                                      .copyWith(
                                                          color: Colors.black),
                                                ),
                                              ),

                                              5.hGap,

                                              /// Address line 2
                                              TextWidget(
                                                textContent: data.addressLine2,
                                                tStyle: style.medium14!,
                                              ),

                                              /// Delete
                                              Align(
                                                alignment:
                                                    Alignment.centerRight,
                                                child: GestureDetector(
                                                  onTap: () {
                                                    _bloc.add(DeleteAddress(
                                                        id: data.addressId
                                                            .toString()));
                                                  },
                                                  child: CustomSvgIcons(
                                                    icon: SvgIcons.deleteIcon,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          );
                        }

                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      },
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
