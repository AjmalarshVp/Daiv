import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/address/domain/address_repo_impl.dart';
import 'package:daiv/module/store/address/presentation/bloc/address_bloc.dart';
import 'package:daiv/module/store/address/presentation/widgets/circular_select_button.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final ValueNotifier<int> _isSwitched = ValueNotifier<int>(0);

  late AddressBloc _bloc;
  @override
  void initState() {
    _bloc = AddressBloc(addressRepo: AddressRepoImpl())..add(GetAllAddress());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return CustomScaffold(
      appBar: CustomAppBar(title: "Addresses"),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              30.hGap,
              CommonElevatedButton(
                isBorderEnable: true,
                label: 'A',
                onPressed: () {
                  context
                      .push(Routes.addAddressScreen)
                      .then((onValue) => _bloc.add(GetAllAddress()));
                },
                buttonWidget: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomSvgIcons(
                      icon: SvgIcons.favIcon,
                      color: Colors.white,
                    ),
                    10.wGap,
                    TextWidget(
                      textContent: "Add Address",
                      tStyle: style.medium14Grey!,
                    ),
                  ],
                ),
              ),
              22.hGap,
              BlocProvider(
                create: (context) => _bloc,
                child: BlocBuilder<AddressBloc, AddressState>(
                  builder: (context, state) {
                    if (state is ShippingAddressState) {
                      return SizedBox(
                        height: 605.h,
                        child: ListView.separated(
                          itemCount: state.addresses.addresses.length,
                          itemBuilder: (context, index) {
                            final data = state.addresses.addresses[index];
                            return GestureDetector(
                              onTap: () {
                                _isSwitched.value = index;
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 10.w, vertical: 10.h),
                                      child: ValueListenableBuilder(
                                          valueListenable: _isSwitched,
                                          builder: (context, val, child) {
                                            return CircularSelectButton(
                                              isSelected: val == index,
                                            );
                                          }),
                                    ),
                                    10.wGap,
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10),
                                      child: SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width /
                                                1.5,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                TextWidget(
                                                  textContent: data.name,
                                                  tStyle: style.medium14!,
                                                ),
                                                if (data.isDefault)
                                                  TextWidget(
                                                    textContent: "Default",
                                                    tStyle: style
                                                        .semiBold12GrayPrimary!,
                                                  ),
                                              ],
                                            ),
                                            TextWidget(
                                              textContent:
                                                  '${data.addressLine1}, ${data.addressLine2} ${data.pinCode}',
                                              tStyle: style.medium13Grey!,
                                              tAlign: TextAlign.left,
                                            ),
                                            TextWidget(
                                              textContent: data.phoneNumber,
                                              tStyle: style.medium14!,
                                            ),
                                            Align(
                                              alignment: Alignment.centerRight,
                                              child: GestureDetector(
                                                onTap: () => context
                                                    .push(
                                                      Routes.addAddressScreen,
                                                      extra: state.addresses
                                                          .addresses[index],
                                                    )
                                                    .then((val) => _bloc
                                                        .add(GetAllAddress())),
                                                child: TextWidget(
                                                  textContent: "Edit",
                                                  tStyle: style.semiBold12!
                                                      .copyWith(
                                                    decoration: TextDecoration
                                                        .underline,
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return 5.hGap;
                          },
                        ),
                      );
                    } else {
                      return Center(
                        child: CircularProgressIndicator(
                          color: theme.primaryColor,
                        ),
                      );
                    }
                  },
                ),
              )
            ],
          ),
        ),
      ),
      // bottomNavigationBar: Padding(
      //   padding: const EdgeInsets.all(12.0),
      //   child: CommonElevatedButton(
      //     label: appLocalizations.shipToThisAddress,
      //     width: MediaQuery.of(context).size.width,
      //   ),
      // ),
    );
  }
}
