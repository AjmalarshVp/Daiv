import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/account_settings/data/address_model.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

class AddressSettingsScreen extends StatefulWidget {
  const AddressSettingsScreen({super.key});

  @override
  State<AddressSettingsScreen> createState() => _AddressSettingsScreenState();
}

class _AddressSettingsScreenState extends State<AddressSettingsScreen> {
  List<AddressModel> addresses = [
    AddressModel(
      name: 'Ashwika',
      address: 'H.no 22/8 KGB Layout, BTM,',
      district: 'Bengaluru',
      pinCode: 560096,
      mobileNo: '9832392393',
      isDefault: true,
    ),
    AddressModel(
      name: 'Someshwar',
      address: 'H.no 22/9 BTM 2nd Stage',
      district: 'Bengaluru',
      pinCode: 650091,
      mobileNo: '918913919',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);

    final appLocalization = AppLocalizations.of(context)!;

    return CustomScaffold(
      appBar: CustomAppBar(
        title: appLocalization.accountSettings,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            // Image.asset(
            //   AssetsPath.signUpCover,
            //   fit: BoxFit.cover,
            //   width: double.maxFinite,
            //   height: size.height,
            // ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => context.push(Routes.addAddressScreen),
                    child: Container(
                      width: double.maxFinite,
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: theme.disabledColor,
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Text(appLocalization.addNewAddress),
                          5.wGap,
                          Icon(Icons.add, color: theme.disabledColor),
                        ],
                      ),
                    ),
                  ),
                  15.hGap,
                  Expanded(
                    child: ListView.separated(
                      separatorBuilder: (ctx, idx) => 10.hGap,
                      itemCount: addresses.length,
                      itemBuilder: (ctx, idx) => AddressWidget(
                        style: style,
                        name: addresses[idx].name,
                        address: addresses[idx].address,
                        isDefault: addresses[idx].isDefault,
                        number: addresses[idx].mobileNo,
                        pinCode: addresses[idx].pinCode.toString(),
                        place: addresses[idx].district,
                        onDeleteTap: () {},
                        onEditTap: () {},
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AddressWidget extends StatelessWidget {
  const AddressWidget({
    super.key,
    required this.style,
    required this.name,
    required this.isDefault,
    required this.address,
    required this.place,
    required this.pinCode,
    required this.number,
    required this.onEditTap,
    required this.onDeleteTap,
  });

  final TextStyleThemeExtension style;
  final String name;
  final bool isDefault;
  final String address;
  final String place;
  final String pinCode;
  final String number;
  final VoidCallback onEditTap;
  final VoidCallback onDeleteTap;

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Container(
      padding: EdgeInsets.all(10),
      width: double.maxFinite,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: const Color(0xFFF1F1F1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      name,
                      style: style.bold14,
                    ),
                    5.wGap,
                    Visibility(
                      visible: isDefault,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color(0XFFE4E4E4),
                        ),
                        child: Text(
                          appLocalization.byDefault,
                        ),
                      ),
                    ),
                  ],
                ),
                7.hGap,
                Text(
                  address,
                ),
                Text('$place - $pinCode'),
                Text(appLocalization.mobileNumber(number)),
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                  onTap: () {
                    context.push(Routes.addNewAddressScreen);
                  },
                  child: CustomSvgIcons(icon: SvgIcons.editIcon)),
              50.hGap,
              GestureDetector(
                  onTap: () {
                    context.push(Routes.deleteAccLandingScreen);
                  },
                  child: CustomSvgIcons(icon: SvgIcons.deleteIcon)),
            ],
          ),
        ],
      ),
    );
  }
}
