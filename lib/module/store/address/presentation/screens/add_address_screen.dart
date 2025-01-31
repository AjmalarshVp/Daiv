// import 'package:daiv/module/store/address/data/model/address_model.dart';
// import 'package:daiv/module/store/address/domain/address_repo_impl.dart';
// import 'package:daiv/module/store/address/presentation/bloc/address_bloc.dart';
// import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
// import 'package:daiv/utils/common_widgets/custom_button.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
// import 'package:daiv/utils/common_widgets/custom_text_field.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
//
// class AddAddressScreen extends StatefulWidget {
//   const AddAddressScreen({super.key, this.address});
//   final Address? address;
//
//   @override
//   State<AddAddressScreen> createState() => _AddAddressScreenState();
// }
//
// class _AddAddressScreenState extends State<AddAddressScreen> {
//   String id = '';
//   final TextEditingController pinCode = TextEditingController();
//   final TextEditingController city = TextEditingController();
//   final TextEditingController state = TextEditingController();
//   final TextEditingController flatNumber = TextEditingController();
//   final TextEditingController locality = TextEditingController();
//   final TextEditingController contactName = TextEditingController();
//   final TextEditingController phnNumber = TextEditingController();
//
//   final ValueNotifier<bool> _isSwitched = ValueNotifier<bool>(false);
//
//   late AddressBloc _bloc;
//
//   @override
//   void initState() {
//     if (widget.address != null) {
//       id = widget.address?.addressId.toString() ?? '';
//       pinCode.text = widget.address?.pinCode ?? '';
//       city.text = widget.address?.city ?? '';
//       state.text = widget.address?.state ?? '';
//       flatNumber.text = widget.address?.addressLine1 ?? '';
//       locality.text = widget.address?.addressLine2 ?? '';
//       contactName.text = widget.address?.name ?? '';
//       phnNumber.text = widget.address?.phoneNumber ?? '';
//     }
//     _bloc = AddressBloc(addressRepo: AddressRepoImpl());
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final appLocalizations = AppLocalizations.of(context)!;
//
//     return CustomScaffold(
//       appBar: CustomAppBar(title: "Shipping Address"),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 20.w),
//         child: SingleChildScrollView(
//           child: BlocProvider(
//             create: (context) => _bloc,
//             child: BlocListener<AddressBloc, AddressState>(
//               listener: (context, state) {
//                 if (state is AddressAddedState) {
//                   CustomSnackBar(
//                           context: context,
//                           message: "Address added successfully")
//                       .showSuccess();
//                 } else if (state is AddressUpdatedState) {
//                   CustomSnackBar(
//                           context: context,
//                           message: "Address updated successfully")
//                       .showSuccess();
//                 } else if (state is AddressDeletedState) {
//                   CustomSnackBar(
//                           context: context,
//                           message: "Address deleted successfully")
//                       .showSuccess();
//                 } else if (state is ErrorState) {
//                   CustomSnackBar(
//                           context: context, message: "Something went wrong.")
//                       .showError();
//                 }
//               },
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CustomTextFormField(
//                     isDisableHintText: true,
//                     textEditingController: pinCode,
//                     labelText: "Pincode*",
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Expanded(
//                         child: CustomTextFormField(
//                           isDisableHintText: true,
//                           textEditingController: city,
//                           labelText: "City*",
//                         ),
//                       ),
//                       Expanded(
//                         child: CustomTextFormField(
//                           isDisableHintText: true,
//                           textEditingController: state,
//                           labelText: "State*",
//                         ),
//                       ),
//                     ],
//                   ),
//                   CustomTextFormField(
//                     isDisableHintText: true,
//                     textEditingController: flatNumber,
//                     labelText: "Flat no/ Building name*",
//                   ),
//                   CustomTextFormField(
//                     isDisableHintText: true,
//                     textEditingController: locality,
//                     hintText: "Locality / Street / Area*",
//                     labelText: "Locality / Street / Area*",
//                     maxLines: 5,
//                   ),
//                    10.hGap,
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text(
//                         "Use as default address",
//                         style: const TextStyle(color: Color(0xffACAEC3)),
//                       ),
//                       ValueListenableBuilder(
//                           valueListenable: _isSwitched,
//                           builder: (context, val, child) {
//                             return CustomSwitch(
//                               value: val,
//                               onChanged: (bool value) {
//                                 _isSwitched.value = !_isSwitched.value;
//                               },
//                             );
//                           })
//                     ],
//                   ),
//                   10.hGap,
//                   CustomTextFormField(
//                     isDisableHintText: true,
//                     textEditingController: contactName,
//                     hintText: "Contact name",
//                     labelText: "Contact name*",
//                   ),
//                   CustomTextFormField(
//                     isDisableHintText: true,
//                     textEditingController: phnNumber,
//                     hintText: "Phone number",
//                     labelText: "Phone number*",
//                   ),
//                   100.hGap,
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: CommonElevatedButton(
//           label: "Save Address",
//           width: MediaQuery.of(context).size.width,
//           isDisable: !(pinCode.text.isNotEmpty &&
//               flatNumber.text.isNotEmpty &&
//               locality.text.isNotEmpty &&
//               contactName.text.isNotEmpty &&
//               phnNumber.text.isNotEmpty),
//           onPressed: () {
//             if (pinCode.text.isNotEmpty &&
//                 flatNumber.text.isNotEmpty &&
//                 locality.text.isNotEmpty &&
//                 contactName.text.isNotEmpty &&
//                 phnNumber.text.isNotEmpty) {
//               if (widget.address != null) {
//                 _bloc.add(
//                   UpdateAddress(
//                     id: id,
//                     address: AddAddress(
//                       name: contactName.text,
//                       phoneNumber: phnNumber.text,
//                       addressLine1: flatNumber.text,
//                       addressLine2: locality.text,
//                       city: city.text,
//                       state: state.text,
//                       country: 'India',
//                       pinCode: pinCode.text,
//                       isDefault: _isSwitched.value,
//                     ),
//                   ),
//                 );
//               } else {
//                 _bloc.add(
//                   AddNewAddress(
//                     address: AddAddress(
//                       name: contactName.text,
//                       phoneNumber: phnNumber.text,
//                       addressLine1: flatNumber.text,
//                       addressLine2: locality.text,
//                       city: city.text,
//                       state: state.text,
//                       country: 'India',
//                       pinCode: pinCode.text,
//                       isDefault: _isSwitched.value,
//                     ),
//                   ),
//                 );
//               }
//             } else {
//               CustomSnackBar(
//                       context: context, message: "Please fill mandatory fields")
//                   .showError();
//             }
//           },
//         ),
//       ),
//     );
//   }
// }
//
// class CustomSwitch extends StatefulWidget {
//   final bool value;
//   final ValueChanged<bool> onChanged;
//   final bool isFill;
//
//   const CustomSwitch(
//       {super.key,
//       required this.value,
//       required this.onChanged,
//       this.isFill = false});
//
//   @override
//   CustomSwitchState createState() => CustomSwitchState();
// }
//
// class CustomSwitchState extends State<CustomSwitch>
//     with SingleTickerProviderStateMixin {
//   AnimationController? _animationController;
//
//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 30));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _animationController!,
//       builder: (context, child) {
//         return GestureDetector(
//           onTap: () {
//             if (_animationController!.isCompleted) {
//               _animationController!.reverse();
//             } else {
//               _animationController!.forward();
//             }
//             widget.value == false
//                 ? widget.onChanged(true)
//                 : widget.onChanged(false);
//           },
//           child: Container(
//             width: 50.0,
//             height: widget.isFill ? 30 : 25.0,
//             decoration: BoxDecoration(
//               color: (widget.isFill && widget.value)
//                   ? const Color(0xff03B087)
//                   : Colors.transparent,
//               borderRadius: BorderRadius.circular(24.0),
//               border: Border.all(
//                   color: widget.isFill
//                       ? const Color(0xff03B087)
//                       : Theme.of(context).primaryColor,
//                   width: 2),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.only(
//                   top: 2.0, bottom: 2.0, right: 2.0, left: 2.0),
//               child: Container(
//                 alignment:
//                     widget.value ? Alignment.centerRight : Alignment.centerLeft,
//                 child: Container(
//                   width: 25.0,
//                   height: 25.0,
//                   decoration: const BoxDecoration(
//                       shape: BoxShape.circle, color: Colors.white),
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
