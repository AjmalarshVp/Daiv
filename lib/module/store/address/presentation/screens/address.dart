import 'package:daiv/module/store_module/presentation/widget/phone_number_widget.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/module/store/address/data/model/address_model.dart';
import 'package:daiv/module/store/address/domain/address_repo_impl.dart';
import 'package:daiv/module/store/address/presentation/bloc/address_bloc.dart';
import 'package:daiv/module/store/address/presentation/widgets/add_address_widget.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key, this.address});

  final Address? address;

  @override
  AddAddressScreenState createState() => AddAddressScreenState();
}

class AddAddressScreenState extends State<AddAddressScreen> {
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
  final ValueNotifier<String?> phoneError = ValueNotifier<String?>(null);

  late AddressBloc _addressBloc;
  bool locationLoadingIndicator = false;
  bool isLoading = false;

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
  bool _isPhoneNumberValid(String value) {
    if (value.isEmpty) return false;
    if (value.length != 10 || !RegExp(r'^[0-9]+$').hasMatch(value)) {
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
    pincodeError.value = null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    final appLocalization = AppLocalizations.of(context)!;
    return BlocProvider.value(
      value: _addressBloc,
      child: BlocListener<AddressBloc, AddressState>(
        bloc: _addressBloc,
        listener: (context, state) {
          if (state is AddressAddedState) {
            isLoading = false;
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
            isLoading = false;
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
                            padding: const EdgeInsets.all(8),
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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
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
                            ValueListenableBuilder<String?>(
                              valueListenable: phoneError,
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
                          if (!isLoading) {
                            isLoading = true;
                            if (!_isPincodeValid(pinCode.text)) {
                              pincodeError.value =
                                  'Enter a valid 6 digit Pincode';
                              isLoading = false;
                              return;
                            }

                            pincodeError.value = null;
                            if (!_isPhoneNumberValid(phnNumber.text)) {
                              phoneError.value =
                              'Please Add 10 digit Phone Number';
                              isLoading = false;
                              return;
                            }

                            phoneError.value = null;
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
    phoneError.dispose();
    _addressBloc.close();
    super.dispose();
  }
}
