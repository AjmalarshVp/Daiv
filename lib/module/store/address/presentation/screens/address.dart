import 'package:daiv/module/store_module/presentation/widget/phone_number_widget.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../../utils/common_widgets/custom_snack_bar.dart';
import '../../data/model/address_model.dart';
import '../../domain/address_repo_impl.dart';
import '../bloc/address_bloc.dart';
import '../widgets/add_address_widget.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({Key? key, this.address}) : super(key: key);
  final Address? address;

  @override
  _AddAddressScreenState createState() => _AddAddressScreenState();
}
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
//   final ValueNotifier<bool> isDefaultAddress = ValueNotifier<bool>(false);
//
//   // final ValueNotifier<bool> _isSwitched = ValueNotifier<bool>(false);
//
//   late AddressBloc _addressBloc;
//
//   @override
//   void initState() {
//     super.initState();
//     _addressBloc = AddressBloc(addressRepo: AddressRepoImpl());
//
//     if (widget.address != null) {
//       id = widget.address!.addressId.toString();
//       pinCode.text = widget.address?.pinCode ?? '';
//       city.text = widget.address?.city ?? '';
//       state.text = widget.address?.state ?? '';
//       flatNumber.text = widget.address?.addressLine1 ?? '';
//       locality.text = widget.address?.addressLine2 ?? '';
//       contactName.text = widget.address?.name ?? '';
//       phnNumber.text = widget.address?.phoneNumber ?? '';
//       isDefaultAddress.value = widget.address?.isDefault ?? false;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider.value(
//       value: _addressBloc,
//       child: BlocListener<AddressBloc, AddressState>(
//         bloc: _addressBloc,
//         listener: (context, state) {
//           if (state is AddressAddedState) {
//             CustomSnackBar(
//               context: context,
//               message: "Address added successfully",
//             ).showSuccess();
//             context.pop(context);
//             context.pop(context);
//           } else if (state is AddressUpdatedState) {
//             CustomSnackBar(
//               context: context,
//               message: "Address updated successfully",
//             ).showSuccess();
//           } else if (state is ErrorState) {
//             CustomSnackBar(
//               context: context,
//               message: "Something went wrong.",
//             ).showError();
//           }
//         },
//         child: CustomScaffold(
//           appBar: CustomAppBar(title: 'Add Address'),
//           body: SafeArea(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Use current location button
//                     GestureDetector(
//                       onTap: handleUseCurrentLocation,
//                       child: Container(
//                         height: 48,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(16),
//                           border: Border.all(color: Colors.grey),
//                         ),
//                         padding: const EdgeInsets.all(12),
//                         child: Row(
//                           children: [
//                             Image.asset(
//                               AssetsPath.location,
//                               width: 40,
//                               height: 40,
//                             ),
//                             const SizedBox(width: 8),
//                             const Text(
//                               'Use current location',
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                                 fontFamily: 'Manrope',
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//
//                     // Pin Code Field
//                     AddAddressWidget(
//                       text: 'Pin Code*',
//                       controller: pinCode,
//                     ),
//                     const SizedBox(height: 16),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: AddAddressWidget(
//                             text: 'City*',
//                             controller: city,
//                           ),
//                         ),
//                         const SizedBox(width: 16),
//                         Expanded(
//                           child: AddAddressWidget(
//                             text: 'State*',
//                             controller: state,
//                           ),
//                         ),
//                       ],
//                     ), // City Field
//
//                     const SizedBox(height: 16),
//
//                     const SizedBox(height: 16),
//
//                     // Flat/Building Field
//                     AddAddressWidget(
//                       text: 'Flat no/Builder name*',
//                       controller: flatNumber,
//                     ),
//                     const SizedBox(height: 16),
//
//                     // Locality Field
//                     AddAddressWidget(
//                       text: 'Locality / Street / Area*',
//                       controller: locality,
//                     ),
//                     const SizedBox(height: 16),
//
//                     // Default Address Toggle
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         const Text(
//                           'Use as Default Address',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             fontFamily: 'Manrope',
//                           ),
//                         ),
//                         ValueListenableBuilder<bool>(
//                           valueListenable: isDefaultAddress,
//
//                           builder: (context, value, _) {
//                             return Switch(
//                               value: value,
//                               onChanged: (newValue) {
//                                 isDefaultAddress.value = newValue;
//                               },
//                               activeColor: const Color(0xFFCD9738),
//                               inactiveTrackColor:Color(0xFFCD9738) ,
//                             );
//                           },
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 16),
//
//                     // Contact Name Field
//                     AddAddressWidget(
//                       text: 'Contact Name*',
//                       controller: contactName,
//                     ),
//                     const SizedBox(height: 16),
//
//                     // Phone Number Field
//                     // AddAddressWidget(
//                     //   text: 'Phone Number*',
//                     //   controller: phnNumber,
//                     // ),
//
//                     PhoneNumberField(
//                       label: 'Phone number',
//                       isRequired: true,
//                       keyboardType: TextInputType.phone,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please enter a phone number';
//                         }
//                         return null;
//                       },
//                       controller: phnNumber,
//                       // controller: phnNumber,
//                     ),
//                     const SizedBox(height: 24),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           bottomNavigationBar: Padding(
//             padding: const EdgeInsets.all(12.0),
//             child: CommonElevatedButton(
//               label: "Save Address",
//               width: MediaQuery.of(context).size.width,
//               isDisable: !(
//                   pinCode.text.isNotEmpty &&
//                   flatNumber.text.isNotEmpty &&
//                   locality.text.isNotEmpty &&
//                   contactName.text.isNotEmpty &&
//                   phnNumber.text.isNotEmpty),
//               onPressed: () {
//                 print(pinCode.text);
//                 print(flatNumber.text);
//                 print(locality.text);
//                 print(contactName.text);
//                 print(phnNumber.text);
//
//                 if (pinCode.text.isNotEmpty &&
//                     flatNumber.text.isNotEmpty &&
//                     locality.text.isNotEmpty &&
//                     contactName.text.isNotEmpty &&
//                     phnNumber.text.isNotEmpty) {
//                   if (widget.address != null) {
//                     _addressBloc.add(
//                       UpdateAddress(
//                         id: id,
//                         address: AddAddress(
//                           name: contactName.text,
//                           phoneNumber: phnNumber.text,
//                           addressLine1: flatNumber.text,
//                           addressLine2: locality.text,
//                           city: city.text,
//                           state: state.text,
//                           country: 'India',
//                           pinCode: pinCode.text,
//                           isDefault: isDefaultAddress.value,
//                         ),
//                       ),
//                     );
//                   } else {
//                     _addressBloc.add(
//                       AddNewAddress(
//                         address: AddAddress(
//                           name: contactName.text,
//                           phoneNumber: phnNumber.text,
//                           addressLine1: flatNumber.text,
//                           addressLine2: locality.text,
//                           city: city.text,
//                           state: state.text,
//                           country: 'India',
//                           pinCode: pinCode.text,
//                           isDefault: isDefaultAddress.value,
//                         ),
//                       ),
//                     );
//                   }
//                 } else {
//                   CustomSnackBar(
//                           context: context,
//                           message: "Please fill mandatory fields")
//                       .showError();
//                 }
//               },
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   void handleUseCurrentLocation() {
//     // Implement logic to fetch and auto-fill the user's current location
//     // CustomSnackBar(context: context, message: "Fetching location...")
//     //     .showInfo();
//   }
//
// /*  void _onSaveAddress() {
//     if (pinCode.text.isEmpty ||
//         city.text.isEmpty ||
//         state.text.isEmpty ||
//         flatNumber.text.isEmpty ||
//         locality.text.isEmpty ||
//         contactName.text.isEmpty ||
//         phnNumber.text.isEmpty) {
//       CustomSnackBar(
//         context: context,
//         message: "Please fill in all required fields",
//       ).showError();
//       return;
//     }
//
//     final address = Address(
//       addressId: widget.address?.addressId ?? 0,
//       pinCode: pinCode.text,
//       city: city.text,
//       state: state.text,
//       addressLine1: flatNumber.text,
//       addressLine2: locality.text,
//       name: contactName.text,
//       phoneNumber: phnNumber.text,
//       isDefault: isDefaultAddress.value,
//       country: 'India',
//     );
//
//     if (widget.address != null) {
//       _addressBloc.add(UpdateAddressEvent(widget.address!.addressId, address));
//     } else {
//       _addressBloc.add(AddAddressEvent(address));
//     }
//   }*/
//
//   @override
//   void dispose() {
//     pinCode.dispose();
//     city.dispose();
//     state.dispose();
//     flatNumber.dispose();
//     locality.dispose();
//     contactName.dispose();
//     phnNumber.dispose();
//     isDefaultAddress.dispose();
//     _addressBloc.close();
//     super.dispose();
//   }
// }

class _AddAddressScreenState extends State<AddAddressScreen> {
  String id = '';
  final TextEditingController pinCode = TextEditingController();
  final TextEditingController city = TextEditingController();
  final TextEditingController stateValue = TextEditingController();
  final TextEditingController flatNumber = TextEditingController();
  final TextEditingController locality = TextEditingController();
  final TextEditingController contactName = TextEditingController();
  final TextEditingController phnNumber = TextEditingController();
  final ValueNotifier<bool> isDefaultAddress = ValueNotifier<bool>(false);
  final ValueNotifier<bool> isButtonEnabled = ValueNotifier<bool>(false);
  final ValueNotifier<String?> pincodeError = ValueNotifier<String?>(null);

  late AddressBloc _addressBloc;
  bool locationLoadingIndicator = false;

  @override
  void initState() {
    super.initState();
    _addressBloc = AddressBloc(addressRepo: AddressRepoImpl());

    if (widget.address != null) {
      id = widget.address!.addressId.toString();
      pinCode.text = widget.address?.pinCode ?? '';
      city.text = widget.address?.city ?? '';
      stateValue.text = widget.address?.state ?? '';
      flatNumber.text = widget.address?.addressLine1 ?? '';
      locality.text = widget.address?.addressLine2 ?? '';
      contactName.text = widget.address?.name ?? '';
      phnNumber.text = widget.address?.phoneNumber ?? '';
      isDefaultAddress.value = widget.address?.isDefault ?? false;
    }

    // Add listeners to text controllers
    pinCode.addListener(_validateFields);
    city.addListener(_validateFields);
    stateValue.addListener(_validateFields);
    flatNumber.addListener(_validateFields);
    locality.addListener(_validateFields);
    contactName.addListener(_validateFields);
    phnNumber.addListener(_validateFields);
  }

  bool _isPincodeValid(String value) {
    if (value.isEmpty) return false;
    if (value.length != 6 || !RegExp(r'^[0-9]+$').hasMatch(value)) {
      return false;
    }
    return true;
  }

  void _validateFields() {
    // Check if all required fields are not empty
    isButtonEnabled.value = pinCode.text.isNotEmpty &&
        city.text.isNotEmpty &&
        stateValue.text.isNotEmpty &&
        flatNumber.text.isNotEmpty &&
        locality.text.isNotEmpty &&
        contactName.text.isNotEmpty &&
        phnNumber.text.isNotEmpty;
    pincodeError.value == null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);

    final appLocalization = AppLocalizations.of(context)!;
    return BlocProvider.value(
      value: _addressBloc,
      child: BlocListener<AddressBloc, AddressState>(
        bloc: _addressBloc,
        listener: (context, state) {
          if (state is AddressAddedState) {
            _addressBloc.add(GetAllAddress());
            CustomSnackBar(
              context: context,
              message: appLocalization.addressAddedSuccessfully,
            ).showSuccess();
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (context.mounted) context.pop();
            });
          } else if (state is AddressUpdatedState) {
            CustomSnackBar(
              context: context,
              message: appLocalization.addressUpdatedSuccessfully,
            ).showSuccess();
          } else if (state is ErrorState) {
            CustomSnackBar(
              context: context,
              message: appLocalization.somethingWentWrong,
            ).showError();
          }
          if (state is LocationLoadingIndicator) {
            locationLoadingIndicator = true;
          }
          if (state is UserCurrentLocation) {
            pinCode.text = state.pinCode;
            flatNumber.text = state.hNo;
            locality.text = state.address;

            locationLoadingIndicator = false;
          }
        },
        child: CustomScaffold(
          appBar: CustomAppBar(title: appLocalization.addAddress),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: BlocBuilder<AddressBloc, AddressState>(
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            _addressBloc.add(FetchCurrentLocation());
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(13),
                              border: Border.all(
                                color: theme.disabledColor,
                              ),
                            ),
                            padding: EdgeInsets.all(8),
                            child: Row(
                              children: [
                                locationLoadingIndicator
                                    ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator())
                                    : Icon(
                                        Icons.my_location,
                                        color: theme.primaryColor,
                                      ),
                                5.wGap,
                                Text(
                                  appLocalization.useMyCurrentlocation,
                                  style: style.bold14,
                                ),
                              ],
                            ),
                          ),
                        ),
                        15.hGap,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AddAddressWidget(
                              text: appLocalization.pincode,
                              controller: pinCode,
                              keyboardType: TextInputType.number,
                              fieldType: 'pincode',
                            ),
                            ValueListenableBuilder<String?>(
                              valueListenable: pincodeError,
                              builder: (context, error, _) {
                                if (error != null) {
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                        top: 4.0, left: 4.0),
                                    child: Text(
                                      error,
                                      style: const TextStyle(
                                        color: Colors.red,
                                        fontSize: 12,
                                      ),
                                    ),
                                  );
                                }
                                return const SizedBox.shrink();
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: AddAddressWidget(
                                text: appLocalization.city,
                                controller: city,
                                fieldType: 'other',
                                keyboardType: TextInputType.text,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: AddAddressWidget(
                                text: appLocalization.state,
                                controller: stateValue,
                                fieldType: 'other',
                                keyboardType: TextInputType.text,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        AddAddressWidget(
                          text: appLocalization.flatNoBuildingName,
                          controller: flatNumber,
                          fieldType: 'other',
                          keyboardType: TextInputType.text,
                        ),
                        const SizedBox(height: 16),
                        AddAddressWidget(
                          text: appLocalization.localityStreetArea,
                          controller: locality,
                          fieldType: 'other',
                          keyboardType: TextInputType.text,
                        ),
                        ValueListenableBuilder<bool>(
                          valueListenable: isDefaultAddress,
                          builder: (context, value, _) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  appLocalization.useasDefaultAddress,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Switch(
                                  value: value,
                                  onChanged: (newValue) {
                                    isDefaultAddress.value = newValue;
                                    // isButtonEnabled.value = true;
                                    if (!newValue) {
                                      isButtonEnabled.value = false;
                                    }
                                    // If toggle is turned ON and fields are valid, enable button
                                    else {
                                      _validateFields();
                                    }
                                  },
                                  activeColor: const Color(0xFFCD9738),
                                  inactiveThumbColor: Colors.white,
                                  inactiveTrackColor: theme.disabledColor,
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        AddAddressWidget(
                          text: appLocalization.contactName,
                          controller: contactName,
                          fieldType: 'name',
                          keyboardType: TextInputType.name,
                        ),
                        const SizedBox(height: 16),
                        PhoneNumberField(
                          label: appLocalization.phoneNumber,
                          isRequired: false,
                          keyboardType: TextInputType.phone,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return appLocalization.enterPhoneNumber;
                            }
                            return null;
                          },
                          controller: phnNumber,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(12.0),
            child: ValueListenableBuilder<bool>(
              valueListenable: isButtonEnabled,
              builder: (context, isEnabled, _) {
                return CommonElevatedButton(
                  label: appLocalization.saveAddress,
                  width: MediaQuery.of(context).size.width,
                  isDisable: !isEnabled,
                  onPressed: isEnabled
                      ? () {
                          if (!_isPincodeValid(pinCode.text)) {
                            pincodeError.value =
                                'Enter a valid 6 digit Pincode';
                            return;
                          }

                          pincodeError.value = null;
                          if (widget.address != null) {
                            _addressBloc.add(
                              UpdateAddress(
                                id: id,
                                address: AddAddress(
                                  name: contactName.text,
                                  phoneNumber: phnNumber.text,
                                  addressLine1: flatNumber.text,
                                  addressLine2: locality.text,
                                  city: city.text,
                                  state: stateValue.text,
                                  country: 'India',
                                  pinCode: pinCode.text,
                                  isDefault: isDefaultAddress.value,
                                ),
                              ),
                            );
                          } else {
                            _addressBloc.add(
                              AddNewAddress(
                                address: AddAddress(
                                  name: contactName.text,
                                  phoneNumber: phnNumber.text,
                                  addressLine1: flatNumber.text,
                                  addressLine2: locality.text,
                                  city: city.text,
                                  state: stateValue.text,
                                  country: 'India',
                                  pinCode: pinCode.text,
                                  isDefault: isDefaultAddress.value,
                                ),
                              ),
                            );
                          }
                        }
                      : null,
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    pinCode.removeListener(_validateFields);
    city.removeListener(_validateFields);
    stateValue.removeListener(_validateFields);
    flatNumber.removeListener(_validateFields);
    locality.removeListener(_validateFields);
    contactName.removeListener(_validateFields);
    phnNumber.removeListener(_validateFields);
    pinCode.dispose();
    city.dispose();
    stateValue.dispose();
    flatNumber.dispose();
    locality.dispose();
    contactName.dispose();
    phnNumber.dispose();
    isDefaultAddress.dispose();
    isButtonEnabled.dispose();
    pincodeError.dispose();
    _addressBloc.close();
    super.dispose();
  }
}
